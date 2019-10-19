From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openems: init at 0.35.0
Date: Sat, 19 Oct 2019 16:05:28 +0000
Message-ID: <69262.rc336743159@nixpkgs.nixlore.dev>
In-Reply-To: <69262.patch.762364baaee5@nixpkgs.nixlore.dev>
References: <69262@nixpkgs.nixlore.dev> <69262.patch.762364baaee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69262#discussion_r336743159
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openems/default.nix b/pkgs/applications/science/electronics/openems/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    sha256 = "1c8wlv0caxlhpicji26k93i9797f1alz6g2kc3fi18id0b0bjgha";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  cmakeFlags = (if withMPI then [ "-DWITH_MPI=ON" ] else []);

```suggestion
  cmakeFlags = stdenv.lib.optionals withMPI [ "-DWITH_MPI=ON" ];
```
