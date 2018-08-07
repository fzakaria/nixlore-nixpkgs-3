From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Tue, 07 Aug 2018 10:29:24 +0000
Message-ID: <44515.c411011399@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-411011399
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line replaces `@var@`s with environment variables in setup hooks:

https://github.com/NixOS/nixpkgs/blob/8bd8c09f98ece814185a0e9b0285ac3c5e51d062/pkgs/stdenv/generic/setup.sh#L1138

----

https://github.com/NixOS/nixpkgs/blob/8bd8c09f98ece814185a0e9b0285ac3c5e51d062/pkgs/development/tools/build-managers/meson/setup-hook.sh#L14-L21 is just used for [multiple outputs](https://nixos.org/nixpkgs/manual/#chap-multiple-output). It is a no-op when not using that.

---

`-Dauto_features=disabled` is currently a no-op. I will make it configurable when we update to meson which supports it.
