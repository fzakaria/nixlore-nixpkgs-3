From: "konstantinous" <konstantinous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Wed, 09 Oct 2019 18:07:59 +0000
Message-ID: <70754.rc333156349@nixpkgs.nixlore.dev>
In-Reply-To: <70754.rc332923131@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.rc332923131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r333156349
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19164,6 +19170,8 @@ in
>  
>    kid3 = libsForQt5.callPackage ../applications/audio/kid3 { };
>  
> +  kio-gdrive = kdeApplications.callPackage ../applications/misc/kio-gdrive { };

Hello,
This package depends on some libraries from kde (e.g. libkgapi, kcalcore, kaccounts-integration). However, this package is not a part of "kde applications" set. I don't know what is the best way to provide these dependencies, but "libsForQt5.callPackage" will not work here...
