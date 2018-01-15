From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcm2niix: init at 1.0.20170130
Date: Mon, 15 Jan 2018 06:01:52 +0000
Message-ID: <33883.rc161435942@nixpkgs.nixlore.dev>
In-Reply-To: <33883.patch.245a67df8bc4@nixpkgs.nixlore.dev>
References: <33883@nixpkgs.nixlore.dev> <33883.patch.245a67df8bc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33883#discussion_r161435942
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    inherit sha256;
> +    owner = "rordenlab";
> +    repo = "dcm2niix";
> +    rev = version;
> +  };
> +
> +  enableParallelBuilding = true;
> +  buildInputs = [ cmake libyamlcpp];

`cmake` should be in `nativeBuildInputs`
