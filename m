From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox fsck breaks NixOS's fsck handling logic
Date: Tue, 08 May 2018 13:40:01 +0000
Message-ID: <40174.c387405554@nixpkgs.nixlore.dev>
In-Reply-To: <40174@nixpkgs.nixlore.dev>
References: <40174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40174#issuecomment-387405554
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's a bug in busybox.

I have found the source code in busybox that emits the message

```
Warning: fsck.ext4 /dev/disk/by-label/root terminated by signal 1
```

It is https://git.busybox.net/busybox/tree/e2fsprogs/fsck.c?h=1_28_3#n456

```c
 child_died:

	status = WEXITSTATUS(status);
	if (WIFSIGNALED(status)) {
		sig = WTERMSIG(status);
		status = EXIT_UNCORRECTED;
		if (sig != SIGINT) {
			printf("Warning: %s %s terminated "
				"by signal %d\n",
				inst->prog, inst->device, sig);
			status = EXIT_ERROR;
		}
	}
```

Luckily it is easy to distinguish this from the upstream, non-busybox `e2progs` `fsck` wrapper, because that one has the following source code instead: https://github.com/tytso/e2fsprogs/blob/d5bd126cd6a06dd2a8652557776ea298fb442912/misc/fsck.c#L619-L620

The message is different (`with signal` vs `by signal`).

Suspiciously, this code is handles the case where fsck was terminated by a signal (`WIFSIGNALED`), but in my case, `fsck.ext4` simply exits with code 1, without any signal being involved. So I suspect that somehow the wrong code path is taken.

---

I have not confirmed whether the upstream fsck wrapper, too, suffers from the bug of not forwarding the exit code of `fsck.ext4` correctly. And I cannot easily try it, because I can't run it from the busybox shell.

But I am reasonably sure that this issue only exists in busybox's fsck wrapper, and that it was introduced in this commit:

https://git.busybox.net/busybox/commit/?id=c4fb8c6ad52e8007c6fa07e40f043bb2e0c043d1

```diff
@@ -439,9 +446,8 @@ static int wait_one(int flags)
 	}
  child_died:
 
-	if (WIFEXITED(status))
-		status = WEXITSTATUS(status);
-	else if (WIFSIGNALED(status)) {
+	status = WEXITSTATUS(status);
+	if (WIFSIGNALED(status)) {
 		sig = WTERMSIG(status);
 		status = EXIT_UNCORRECTED;
 		if (sig != SIGINT) {
```

This change busybox changed the semantics of the original fsck code.

You can only reasonably call `WEXITSTATUS()` on `status` if you checked `WIFEXITED()` before, because as documented in `waitstatus.h`:

```c
/* If WIFEXITED(STATUS), the low-order 8 bits of the status.  */
#define	__WEXITSTATUS(status)	(((status) & 0xff00) >> 8)
```

Doing `status = WEXITSTATUS(status);` unconditionally will mask away the parts of `status` that indicate whether a signal was raised, so that afterwards `WIFSIGNALED()` is true even if no signal was raised.

So that's why busybox's `fsck` doesn't forward `fsck.ext4`'s status code correctly.
