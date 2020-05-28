From: "mamueller" <mamueller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Thu, 28 May 2020 10:22:10 +0000
Message-ID: <67338.rc431733123@nixpkgs.nixlore.dev>
In-Reply-To: <67338.rc318167924@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.rc318167924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r431733123
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -1,50 +1,73 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "161pqb7xc9nj0dlnp6ply8c6zv68y1frq619xqfrpmc9s1932jzk";
> -  };
> +    patches=[./parallel4Detection.patch];
> +  
> +    preBuild= if mpiSupport then ''

I would like to address this but I am not sure how (I do not know what is in the makeFlagsArray originally I was just happy to add the required lines)
I would like to know what I should have done to learn.
