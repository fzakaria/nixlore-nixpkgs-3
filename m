From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitqlient: init at 1.1.0
Date: Mon, 04 May 2020 15:30:12 +0000
Message-ID: <86706.rc419523695@nixpkgs.nixlore.dev>
In-Reply-To: <86706.patch.f1836038d876@nixpkgs.nixlore.dev>
References: <86706@nixpkgs.nixlore.dev> <86706.patch.f1836038d876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86706#discussion_r419523695
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3693,6 +3693,8 @@ in
>  
>    gitaly = callPackage ../applications/version-management/gitlab/gitaly { };
>  
> +  gitqlient = qt5.callPackage ../applications/version-management/gitqlient { };

It seems it is much more common to use 

```suggestion
  gitqlient = libsForQt5.callPackage ../applications/version-management/gitqlient { };
```
