From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 0.10.0 -> 0.12.0rc0
Date: Wed, 30 Nov 2016 21:37:18 +0000
Message-ID: <20794.rc90333934@nixpkgs.nixlore.dev>
In-Reply-To: <20794.patch.69c9298259c2@nixpkgs.nixlore.dev>
References: <20794@nixpkgs.nixlore.dev> <20794.patch.69c9298259c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20794#discussion_r90333934
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18925,15 +18925,18 @@ in {
> [...]
>    protobuf3_0 = (self.protobufBuild pkgs.protobuf3_0).override { doCheck = false; };
> -  protobuf3_0_0b2 = (self.protobufBuild pkgs.protobuf3_0_0b2).override { doCheck = false; };
>    protobuf2_6 = self.protobufBuild pkgs.protobuf2_6;
>    protobuf2_5 = self.protobufBuild pkgs.protobuf2_5;
>    protobufBuild = protobuf: buildPythonPackage rec {
>      inherit (protobuf) name src;
> -    disabled = isPy3k || isPyPy;
> +    isV2_6 = versionAtLeast protobuf.version "2.6.0";

`isV2_6 = protobuf.version == "2.6.0";`?
