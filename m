From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facette: remove
Date: Mon, 06 Jan 2020 14:35:17 +0000
Message-ID: <77078.rc363318097@nixpkgs.nixlore.dev>
In-Reply-To: <77078.patch.d56e84b9c4e5@nixpkgs.nixlore.dev>
References: <77078@nixpkgs.nixlore.dev> <77078.patch.d56e84b9c4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77078#discussion_r363318097
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15113,8 +15113,6 @@ in
>  
>    exim = callPackage ../servers/mail/exim { };
>  
> -  facette = callPackage ../servers/monitoring/facette { };

can you add a `throw` to `aliases.nix`.
```
facette = throw "facette has been removed"; # YYYY-MM-DD
```

etc etc.
