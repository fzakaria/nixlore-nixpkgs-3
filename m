From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Duplicates in androidenv generated/addons.nix
Date: Sun, 26 Apr 2020 08:18:37 +0000
Message-ID: <86043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86043
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There are duplicate entries in `pkgs/development/mobile/androidenv/generated/addons.nix` which cause errors.

**Links**
There are three sections:
https://github.com/NixOS/nixpkgs/blob/7c399a4ee080f33cc500a3fda33af6fccfd617bd/pkgs/development/mobile/androidenv/generated/addons.nix#L659-L720
and
https://github.com/NixOS/nixpkgs/blob/7c399a4ee080f33cc500a3fda33af6fccfd617bd/pkgs/development/mobile/androidenv/generated/addons.nix#L723-L752
and
https://github.com/NixOS/nixpkgs/blob/7c399a4ee080f33cc500a3fda33af6fccfd617bd/pkgs/development/mobile/androidenv/generated/addons.nix#L883-L944

**Additional context**
I had to fix this in my own fork with https://github.com/status-im/nixpkgs/commit/9897bd27ddf192960e8f3ca2479835e408507318.

I assume there needs to be a proper fix that will prevent this in the future in either of these files:
* [`pkgs/development/mobile/androidenv/generate.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/generate.sh)
* [`pkgs/development/mobile/androidenv/convertaddons.xsl`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/convertaddons.xsl)

**Notify maintainers**
@OmnipotentEntity @lucafavatella @svanderburg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86043
