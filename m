From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Wed, 14 Aug 2019 21:29:17 +0000
Message-ID: <64607.rc314091801@nixpkgs.nixlore.dev>
In-Reply-To: <64607.patch.38b057f6ca65@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev> <64607.patch.38b057f6ca65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#discussion_r314091801
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ufraw/default.nix b/pkgs/applications/graphics/ufraw/default.nix
> @@ -1,38 +1,72 @@
> [...]
> +  pname = "ufraw";
> +  version = "unstable-2019-06-12";
>  
> -  src = fetchurl {
> -    # XXX: These guys appear to mutate uploaded tarballs!
> -    url = "mirror://sourceforge/ufraw/${name}.tar.gz";
> -    sha256 = "0pm216pg0vr44gwz9vcvq3fsf8r5iayljhf5nis2mnw7wn6d5azp";
> +  src = fetchFromGitHub {

Please add a comment with explanation and a more detailed description of the reason for switching to the fork, in the commit message.
