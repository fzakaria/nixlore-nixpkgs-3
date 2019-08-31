From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: 6.0.0 -> 6.1.0
Date: Sat, 31 Aug 2019 05:56:50 +0000
Message-ID: <67811.rc319712869@nixpkgs.nixlore.dev>
In-Reply-To: <67811.patch.b79f6f68a7d9@nixpkgs.nixlore.dev>
References: <67811@nixpkgs.nixlore.dev> <67811.patch.b79f6f68a7d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67811#discussion_r319712869
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/neofetch/default.nix b/pkgs/tools/misc/neofetch/default.nix
> @@ -1,18 +1,18 @@
> [...]
>    };
>  
>    dontBuild = true;
>  
> -
>    makeFlags = [
>      "PREFIX=$(out)"
>      "SYSCONFDIR=$(out)/etc"

```suggestion
     "SYSCONFDIR=${placeholder "out"}/etc"
```
