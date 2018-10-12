From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpgtk: init at 5.7.4
Date: Fri, 12 Oct 2018 14:59:27 +0000
Message-ID: <48270.rc224814889@nixpkgs.nixlore.dev>
In-Reply-To: <48270.patch.5d53675c2fa5@nixpkgs.nixlore.dev>
References: <48270@nixpkgs.nixlore.dev> <48270.patch.5d53675c2fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48270#discussion_r224814889
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/wpgtk/default.nix b/pkgs/tools/X11/wpgtk/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "wpgtk";
> +    rev = "${version}";
> +    sha256 = "0c0kmc18lbr7nk3hh44hai9z06lfsgwxnjdv02hpjwrxg40zh726";
> +  };
> +
> +  pythonEnv = python3.withPackages(ps: with ps; [ pygobject3 pillow pip]);
> +
> +  propagatedBuildInputs = [

Propagating these is pointless – it means that the listed packages will be added to the inputs of packages depending on this package. The programs that are executed during build should go to `nativeBuildInputs`; those executed at runtime should go to `buildInputs`.
