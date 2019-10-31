From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-custodian: init at 0.8.45.1
Date: Thu, 31 Oct 2019 07:45:25 +0000
Message-ID: <72325.rc340993883@nixpkgs.nixlore.dev>
In-Reply-To: <72325.patch.5917f5808475@nixpkgs.nixlore.dev>
References: <72325@nixpkgs.nixlore.dev> <72325.patch.5917f5808475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72325#discussion_r340993883
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -803,6 +803,8 @@ in
>  
>    claws = callPackage ../tools/misc/claws { };
>  
> +  cloud-custodian = callPackage ../tools/networking/cloud-custodian { };

alternative
```suggestion
  cloud-custodian = python3Packages.callPackage ../tools/networking/cloud-custodian { };
```

then declare all your needed packages like you would as if it were in python-modules
