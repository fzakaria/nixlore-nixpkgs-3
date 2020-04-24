From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix haskellPackages.headed-megaparsec
Date: Fri, 24 Apr 2020 09:17:43 +0000
Message-ID: <85847.rc414425107@nixpkgs.nixlore.dev>
In-Reply-To: <85847.patch.078f3bababd4@nixpkgs.nixlore.dev>
References: <85847@nixpkgs.nixlore.dev> <85847.patch.078f3bababd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85847#discussion_r414425107
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1523,4 +1523,7 @@ self: super: {
>      sha256 = "sha256:0xbfhzhzg94b4r5qy5dg1c40liswwpqarrc2chcwgfbfnrmwkfc2";
>    });
>  
> +  # Depends on selective >= 0.4, but the default of selective is 0.3
> +  headed-megaparsec = addBuildDepend super.headed-megaparsec super.selective_0_4_1;

I think normally we write this like the following:

```nix
  headed-megaparsec = super.headed-megaparsec.override {
    selective = self.selective_0_4_1;
  };
```

Please fix this up (and make sure it still compiles correctly).
