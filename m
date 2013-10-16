From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "systemctl list-unit-files" doesn't work
Date: Wed, 16 Oct 2013 19:50:01 +0000
Message-ID: <1083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1083
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails as follows:

```
$ systemctl list-unit-files                         
Failed to issue method call: Too many levels of symbolic links
```

Strace shows that this is because /etc/systemd/system is a symlink, and systemd doesn't expect that:

```
open("/etc/systemd/system", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC) = -1 ELOOP (Too many levels of symbolic links)
```

(Note the O_NOFOLLOW.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1083
