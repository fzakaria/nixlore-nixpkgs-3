From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: create `doc` option-set
Date: Fri, 22 Jan 2016 12:51:29 +0000
Message-ID: <12542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12542
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose to create nixos option-set `doc` or `documentation` if you want it longer. What I think should be put there:
- `doc.nixosManual`, moved from `services.`. I don't consider the tty service to be the primary function, moreover it's disabled by default. The option provides the manual in `systemPackages`, `nixos-help` command, etc.
- `doc.man`, moved from `programs.*`. The option also affects linking manual pages into the system path.
- `doc.info` could be created, analogical to `doc.man`. Also some option(s) to link the other kinds of docs could be created.
- Maybe I've missed something?

Of course, there would be corresponding shuffle of `<nixpkgs/nixos/**.nix>` files to `<nixpkgs/nixos/modules/doc/*>`, perhaps also including `misc/meta.nix`. Any thoughts? Related: #11499 and linked issues.

I planned to implement this myself, but first I'd like to have some confidence that such a change would be accepted in principle.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12542
