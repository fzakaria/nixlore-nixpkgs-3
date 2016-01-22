From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-collect-garbage -d -> No space left on device
Date: Fri, 22 Jan 2016 23:25:04 +0000
Message-ID: <12559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12559
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how can we help users in this case?

```
$ nix-collect-garbage -d
removing old generations of profile /nix/var/nix/profiles/per-user/davidak/channels
terminate called after throwing an instance of 'nix::SysError'
  what():  writing to file: No space left on device
Aborted
```
- catch this error and output a more helpful message, suggest to delete files manually (for example from /tmp)
- reduce file size that `nix-collect-garbage -d` has to write (i had 2,5 MB free and still got this)
- reserve some free space in NixOS for critical tasks like this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12559
