From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fontconfig incompatibilities
Date: Fri, 28 Mar 2014 20:17:28 +0000
Message-ID: <2050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2050
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Situation

Currently we have fontconfig-2.10.*. With 2.11 the format of fontconfig's xmls changed a bit. Newer fontconfig probably works with old-style `/etc/fonts` since b16994f, but the other way won't work (it doesn't handle invalid config well).

If we want to use `/etc/fonts` of non-nixos, then I don't think we can do that without nontrivial patching work to make fontconfig better handle invalid files. The issue there is worse, as we don't even know/control what is in `/etc/`, so either of the versions probably won't work (and we don't know which).
#### First ideas

My long-term opinion is that generally, default configuration should be hard-coded in nix store, and `/etc/*` should be minimal, only specifying where that particular machine wants something different than default.

With fontconfig this is doable, IIRC, by specifying an include of some `/etc/` path in the nix-stored config. If the format changes in future, I only expect it would be in a little used part again, so it seems much less likely that someone gets into a similar conflict in future.

If this config override was present on some **non**-standard `/etc/` path in nixos, then people could do overrides in there. On non-nixos people would get the default behavior regardless of their `/etc/fonts`, which is IMHO the best we can currently do with fontconfig behaving this way. _(I would have to check if including a non-existent file leads to similar problems, but that should be a single easily patchable case.)_

---

The discussion started below https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38775085

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2050
