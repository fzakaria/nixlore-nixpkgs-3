From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.Nikola: 7.8.15 -> 8.0.1
Date: Wed, 12 Sep 2018 18:24:34 +0000
Message-ID: <46564.rc217140111@nixpkgs.nixlore.dev>
In-Reply-To: <46564.patch.f9e7e3887bae@nixpkgs.nixlore.dev>
References: <46564@nixpkgs.nixlore.dev> <46564.patch.f9e7e3887bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46564#discussion_r217140111
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Nikola/default.nix b/pkgs/development/python-modules/Nikola/default.nix
> @@ -25,30 +25,42 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "182b4b9254f0d710603ba491853429ad6ef3f955f3e718191336b44cfd649000";
> +    sha256 = "16igr1zr1vi3fl2vfpvk5jn9a8cqrpcxf0kmw97vy41mlnr6j1gd";
>    };
>  
> +  LANG = "en_US.UTF-8"; # fixes an error during testing

its preferred to specify them only in the phase needing them, so `LANG="en_US.UTF-8" py.test .`
