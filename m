From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-pam: init at 1.8.4
Date: Mon, 17 Feb 2020 21:06:34 +0000
Message-ID: <79274.rc380365859@nixpkgs.nixlore.dev>
In-Reply-To: <79274.patch.7e80206e7690@nixpkgs.nixlore.dev>
References: <79274@nixpkgs.nixlore.dev> <79274.patch.7e80206e7690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79274#discussion_r380365859
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-pam/default.nix b/pkgs/development/python-modules/python-pam/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "c856d9c89fedb33951dd8a95727ae57c6887b02d065bbdffd2fd9dbc0183909b";
> +  };
> +  
> +  # ctypes.util.find_library does not work on Nix
> +  patchPhase = ''

postPatch
