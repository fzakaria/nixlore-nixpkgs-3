From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fverb: init at unstable-2020-06-09
Date: Tue, 09 Jun 2020 19:10:23 +0000
Message-ID: <85776.rc437657474@nixpkgs.nixlore.dev>
In-Reply-To: <85776.rc429536230@nixpkgs.nixlore.dev>
References: <85776@nixpkgs.nixlore.dev> <85776.rc429536230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85776#discussion_r437657474
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fverb/default.nix b/pkgs/applications/audio/fverb/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchFromGitHub
> +, faust2lv2
> +}:
> +stdenv.mkDerivation rec {
> +
> +  pname = "fverb";
> +  # no release yet:
> +  version = "unstable-2020-04-04";

As discussed in that issue, it was not a release.
I have updated to the latest commit now.

Slightly related, because te new version has a makefile: https://github.com/jpcima/fverb/issues/4#issuecomment-641498128:
Do you know why some packages need
``  makeFlags = [ "PREFIX=$out" ];`` and some need ``  makeFlags = [ "PREFIX=${placeholder "out"}" ];``?
Most packages don't need any of that, because nix sets PREFIX automatically, iiuc.
