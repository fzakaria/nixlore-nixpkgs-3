From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edward: init at 1.2.2
Date: Fri, 03 Mar 2017 16:21:03 +0000
Message-ID: <23452.rc104187970@nixpkgs.nixlore.dev>
In-Reply-To: <23452.patch.57486f21a3e5@nixpkgs.nixlore.dev>
References: <23452@nixpkgs.nixlore.dev> <23452.patch.57486f21a3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23452#discussion_r104187970
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6672,6 +6672,30 @@ in {
> [...]
> +    disabled = !(isPy27 || pythonAtLeast "3.4");
> +
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "0h9i15l7mczwx8jvabjbvxjjidr13x81h6vylb1p8r308w01r2as";
> +    };
> +
> +    doCheck = false;

if you disable the tests, then at least explain here why.
