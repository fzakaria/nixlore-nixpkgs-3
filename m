From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pastel: init at 0.5.3
Date: Mon, 16 Sep 2019 21:13:46 +0000
Message-ID: <68921.rc324888686@nixpkgs.nixlore.dev>
In-Reply-To: <68921.patch.80ddf729869f@nixpkgs.nixlore.dev>
References: <68921@nixpkgs.nixlore.dev> <68921.patch.80ddf729869f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68921#discussion_r324888686
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1872,6 +1872,8 @@ in
>  
>    optar = callPackage ../tools/graphics/optar {};
>  
> +  pastel = callPackage ../applications/misc/pastel { };

I'll throw you a bone to fix the eval, :)
```suggestion
  pastel = callPackage ../applications/misc/pastel {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
