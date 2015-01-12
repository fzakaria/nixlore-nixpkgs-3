From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium not starting up since latest kernel update
Date: Mon, 12 Jan 2015 17:44:55 +0000
Message-ID: <5730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5730
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I updated from kernel `3.18.1` to `3.18.2`, chromium doesn't start up anymore.

When starting chromium, I only see these messages in the console:
```
Can't write to gid_map.
setresgid: Invalid argument
Could not drop privileges: Invalid argument
Read on socketpair: Success
```
Then it appears to hang. There is a `chromium-sandbox` process in a zombie state at this point in time.

I have straced the process, and it looks like the message `Could not drop privileges: Invalid argument` is related to this syscall:
```
[pid 19173] setresgid(65534, 65534, 65534) = -1 EINVAL (Invalid argument)
```
In the kernel changelog, the only change from `3.18.1` -> `3.18.2` related to the above syscall seems to be:
```
commit 335f060430dce42d7abc3a647f2d40de5a63c0cb
Author: Eric W. Biederman <ebiederm@xmission.com>
Date:   Fri Dec 5 18:26:30 2014 -0600

    userns: Check euid no fsuid when establishing an unprivileged uid mapping

    commit 80dd00a23784b384ccea049bfb3f259d3f973b9d upstream.

    setresuid allows the euid to be set to any of uid, euid, suid, and
    fsuid.  Therefor it is safe to allow an unprivileged user to map
    their euid and use CAP_SETUID privileged with exactly that uid,
    as no new credentials can be obtained.

    I can not find a combination of existing system calls that allows setting
    uid, euid, suid, and fsuid from the fsuid making the previous use
    of fsuid for allowing unprivileged mappings a bug.

    This is part of a fix for CVE-2014-8989.
```
So at first glance, it appears that the fix for this CVE broke Chromium (or perhaps more specifically, the Chromium sandbox)?

On the other hand, I know we have some Nixpkgs-specific sandbox code in our version of Chromium, so I'm reporting the bug here before reporting it upstream.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5730
