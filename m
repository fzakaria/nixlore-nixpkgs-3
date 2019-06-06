From: "JorisE" <JorisE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sngrep: init at 1.4.6
Date: Thu, 06 Jun 2019 19:05:54 +0000
Message-ID: <62769.rc291329040@nixpkgs.nixlore.dev>
In-Reply-To: <62769.rc291276641@nixpkgs.nixlore.dev>
References: <62769@nixpkgs.nixlore.dev> <62769.rc291276641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62769#discussion_r291329040
X-GitHub-Login: JorisE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/sngrep/default.nix b/pkgs/applications/networking/sniffers/sngrep/default.nix
> @@ -0,0 +1,34 @@
> +{stdenv, autoconf, automake, fetchFromGitHub, libpcap, ncurses, openssl, pcre}:
> +
> +stdenv.mkDerivation rec {
> +  name = "sngrep-${version}";

Thanks for that! Do you know if `pname` is documented anywhere? As I gather from [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L288), the packagename becomes a concatenation of the `pname` and the `version attribute, but I can't find anything about it in the nixpkgs manual.
