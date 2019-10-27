From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deeptools: init at 3.3.1
Date: Sun, 27 Oct 2019 18:29:26 +0000
Message-ID: <70995.rc339356799@nixpkgs.nixlore.dev>
In-Reply-To: <70995.patch.b46d4eae600e@nixpkgs.nixlore.dev>
References: <70995@nixpkgs.nixlore.dev> <70995.patch.b46d4eae600e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70995#discussion_r339356799
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23190,6 +23190,8 @@ in
>  
>    dcm2niix = callPackage ../applications/science/biology/dcm2niix { };
>  
> +  deeptools = python3Packages.callPackage ../applications/science/biology/deeptools { };

```suggestion
  deeptools = callPackage ../applications/science/biology/deeptools { python = python3; };
```
