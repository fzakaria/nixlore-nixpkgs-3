From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reno: init at 1.8.0
Date: Thu, 27 Oct 2016 07:12:18 +0000
Message-ID: <19866.rc85277522@nixpkgs.nixlore.dev>
In-Reply-To: <19866.r6001356@nixpkgs.nixlore.dev>
References: <19866@nixpkgs.nixlore.dev> <19866.r6001356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19866#discussion_r85277522
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22182,6 +22182,29 @@ in modules // {
> [...]
> +    dontStrip = true;
> +    propagatedBuildInputs = with self; [ pbr six pyyaml ];
> +    buildInputs = with self; [ Babel testtools testscenarios oslotest ];
> +
> +    meta = {
> +      description = "Release Notes Manager";
> +      homepage = http://docs.openstack.org/developer/reno/;
> +      license = licenses.asl20;

please add yourself as maintainer. Don't forget to add yourself to lib.maintainers as well if you haven't done so yet.
