From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hobbes: init at latest
Date: Tue, 10 Mar 2020 11:32:48 +0000
Message-ID: <79699.rc390251899@nixpkgs.nixlore.dev>
In-Reply-To: <79699.patch.704e60443af4@nixpkgs.nixlore.dev>
References: <79699@nixpkgs.nixlore.dev> <79699.patch.704e60443af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79699#discussion_r390251899
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -171,6 +171,8 @@ in
>  
>    deadcode = callPackage ../development/tools/deadcode { };
>  
> +  hobbes = callPackage ../development/tools/hobbes { };

```suggestion
  hobbes = callPackage ../development/tools/hobbes { stdenv = gcc6Stdenv; };
```
