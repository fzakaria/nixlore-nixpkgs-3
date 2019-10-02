From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [backport] corebird: drop discontinued package and replace with cawbird
Date: Wed, 02 Oct 2019 22:00:36 +0000
Message-ID: <70287.rc330791032@nixpkgs.nixlore.dev>
In-Reply-To: <70287.patch.9dfd42f8ee6f@nixpkgs.nixlore.dev>
References: <70287@nixpkgs.nixlore.dev> <70287.patch.9dfd42f8ee6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70287#discussion_r330791032
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1376,7 +1378,7 @@ in
>  
>    copyright-update = callPackage ../tools/text/copyright-update { };
>  
> -  corebird = callPackage ../applications/networking/corebird { };
> +  corebird = throw "corebird has been discontinued, use cawbird instead";

This should be in `aliases.nix` see https://github.com/NixOS/nixpkgs/commit/294093669f9ae5e3e4d79ab2bde673bd10b38bb6

Can you format the message like?
```
throw "deprecated 2019-10-02: See https://www.patreon.com/posts/corebirds-future-18921328. Please use Cawbird as replacement.";
```

etc. or similar
