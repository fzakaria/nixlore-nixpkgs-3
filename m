From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] illum: init at 0.4
Date: Sat, 04 Feb 2017 17:00:18 +0000
Message-ID: <22175.rc99470321@nixpkgs.nixlore.dev>
In-Reply-To: <22175.rc99467419@nixpkgs.nixlore.dev>
References: <22175@nixpkgs.nixlore.dev> <22175.rc99467419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22175#discussion_r99470321
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/illum/default.nix b/pkgs/tools/system/illum/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "48ce8631346b1c88a901a8e4fa5fa7e8ffe8e418";
> +    sha256 = "05v3hz7n6b1mlhc6zqijblh1vpl0ja1y8y0lafw7mjdz03wxhfdb";
> +  };
> +
> +  buildInputs = [ bash pkgconfig ninja libevdev libev ];
> +
> +  configurePhase = ''
> +    bash ./configure

Hm, I see. Sounds like an impurity issue (if travis runs on ubuntu, `/bin/sh` is `dash`, I think). You could either patch the shebang of `configure` (e.g., using the `patchShebangs` helper in `preConfigure`) or leave it as is; `bash` ought to be available in the build environment without adding it to the build inputs, at any rate.
