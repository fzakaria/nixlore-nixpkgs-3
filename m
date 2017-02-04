From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] illum: init at 0.4
Date: Sat, 04 Feb 2017 14:11:37 +0000
Message-ID: <22175.rc99467342@nixpkgs.nixlore.dev>
In-Reply-To: <22175.patch.d91b39b3f966@nixpkgs.nixlore.dev>
References: <22175@nixpkgs.nixlore.dev> <22175.patch.d91b39b3f966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22175#discussion_r99467342
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/illum/default.nix b/pkgs/tools/system/illum/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchgit {
> +    url = "https://github.com/jmesmon/illum.git";
> +    fetchSubmodules = true;
> +    rev = "48ce8631346b1c88a901a8e4fa5fa7e8ffe8e418";
> +    sha256 = "05v3hz7n6b1mlhc6zqijblh1vpl0ja1y8y0lafw7mjdz03wxhfdb";
> +  };
> +
> +  buildInputs = [ bash pkgconfig ninja libevdev libev ];

`bash` is already part of `stdenv`
