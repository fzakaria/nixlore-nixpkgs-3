From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 18:42:42 +0000
Message-ID: <17460.c237645311@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237645311
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cp /nix/store/vycrgv9bbaawvfz69lac6avl860yg15h-chromium-52.0.2743.116/libexec/chromium/chrome-sandbox .
$ sudo chown 0.0 chrome-sandbox 
$ sudo chmod u+s chrome-sandbox

$ ls -l chrome-sandbox
-r-sr-xr-x  1 root  root   23K Aug  4 19:37 chrome-sandbox*

$ ./chrome-sandbox /nix/store/vycrgv9bbaawvfz69lac6avl860yg15h-chromium-52.0.2743.116/libexec/chromium/chromium 
The setuid sandbox provides API version 1, but you need 0
Please read https://chromium.googlesource.com/chromium/src/+/master/docs/linux_suid_sandbox_development.md.

The setuid sandbox is not running as root. Common causes:
  * An unprivileged process using ptrace on it, like a debugger.
  * A parent process set prctl(PR_SET_NO_NEW_PRIVS, ...)
Failed to move to new namespace: PID namespaces supported, Network namespace supported, but failed: errno = Operation not permitted
```

That's a bit concerning.
