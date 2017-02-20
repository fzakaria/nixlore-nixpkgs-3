From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live kernel patching using kexec
Date: Mon, 20 Feb 2017 21:40:50 +0000
Message-ID: <10726.c281187844@nixpkgs.nixlore.dev>
In-Reply-To: <10726@nixpkgs.nixlore.dev>
References: <10726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10726#issuecomment-281187844
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage, again :)

The CRIU package is [available](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/criu/default.nix) by now :smile:

However, it seems like the KUP project isn't making any progress (source code is still not available and probably never will be).

Is this issue still relevant?
Imho live-patching for the kernel would be great, but we need someone to spend time on this (issue).

Some notes:
- AFAIK live-patching only works for small security-patches -> upgrading the kernel won't be possible that way
- [livepatch](https://www.kernel.org/doc/Documentation/livepatch/livepatch.txt) seems like the way to go
  - Merged into the Linux kernel
  - But: only limited features yet
- If we need more features we could use [kpatch](https://github.com/dynup/kpatch) (or kGraft)
  - Could be used with livepatch as well
