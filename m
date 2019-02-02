From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nicotine-plus: init at 1.4.1
Date: Sat, 02 Feb 2019 00:48:35 +0000
Message-ID: <53717.rc253242645@nixpkgs.nixlore.dev>
In-Reply-To: <53717.patch.9d874dcbcb2c@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev> <53717.patch.9d874dcbcb2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717#discussion_r253242645
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18403,6 +18403,8 @@ in
>  
>    natron = callPackage ../applications/video/natron { };
>  
> +  nicotine-plus = callPackage ../applications/networking/soulseek/nicotine-plus { };

```suggestion
  nicotine-plus = callPackage ../applications/networking/soulseek/nicotine-plus {
    geoip = geoipWithDatabase;
  };
```
