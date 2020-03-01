From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: 3.0.14 -> 3.3.9 & fix build
Date: Sun, 01 Mar 2020 18:59:37 +0000
Message-ID: <81443.rc386131687@nixpkgs.nixlore.dev>
In-Reply-To: <81443.rc386124039@nixpkgs.nixlore.dev>
References: <81443@nixpkgs.nixlore.dev> <81443.rc386124039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81443#discussion_r386131687
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/iterm2/default.nix b/pkgs/applications/misc/iterm2/default.nix
> @@ -1,31 +1,48 @@
>  { stdenv, fetchFromGitHub }:
>  
> + /*
> + This derivation is impure: it relies on an Xcode toolchain being installed
> + and available in the expected place. The values of sandboxProfile
> + are copied pretty directly from the MacVim derivation, which
> + is also impure. In order to build you at least need the `build-use-chroot`
> + option set to `relaxed` or set the `sandbox` option to `false`.

@earksiinni Sorry about the confusion, I corrected my comment in a second commit.
