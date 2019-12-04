From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peepdf: init at 0.4.2
Date: Wed, 04 Dec 2019 22:12:45 +0000
Message-ID: <69324.rc354011780@nixpkgs.nixlore.dev>
In-Reply-To: <69324.patch.0bd80daf4709@nixpkgs.nixlore.dev>
References: <69324@nixpkgs.nixlore.dev> <69324.patch.0bd80daf4709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69324#discussion_r354011780
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/peepdf/default.nix b/pkgs/tools/security/peepdf/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "0.4.2";
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "1sblv9dsfvh773qmjpxpzlcxibms6kq2x0rkyh55q8njxh16v1kx";
> +  };
> +
> +  postPatch = "sed -i 's/==/>=/' setup.py";

Can you add a comment about what this is for?
