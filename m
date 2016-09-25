From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django_accept_header: init at 0.3.2
Date: Sun, 25 Sep 2016 20:00:26 +0000
Message-ID: <18960.rc80390529@nixpkgs.nixlore.dev>
In-Reply-To: <18960.patch.81562f0d57a7@nixpkgs.nixlore.dev>
References: <18960@nixpkgs.nixlore.dev> <18960.patch.81562f0d57a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18960#discussion_r80390529
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9480,6 +9480,25 @@ in modules // {
> [...]
> +
> +    buildInputs =  with self; [ pytest ];
> +    propagatedBuildInputs = with self; [ django ];
> +
> +    meta = {
> +      descriotion = "A Django middleware that inspects the HTTP Accept headers sent by browsers";
> +      homepage = https://github.com/fladi/django-accept-header;
> +      license = lib.licenses.free; # ISC License (ISCL), MIT like

`stdenv.lib.licenses.free`, see travis
