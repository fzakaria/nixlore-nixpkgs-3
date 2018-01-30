From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Tue, 30 Jan 2018 10:19:17 +0000
Message-ID: <34188.rc164696388@nixpkgs.nixlore.dev>
In-Reply-To: <34188.rc163295765@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev> <34188.rc163295765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#discussion_r164696388
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11954,6 +11954,8 @@ with pkgs;
>  
>    hiawatha = callPackage ../servers/http/hiawatha {};
>  
> +  home-assistant = python3Packages.callPackage ../servers/home-assistant { };

Currently the not overridden Python package set (see arguments `python` and `isPy3k`) is mixed with the overridden set. That should not happen. 

> I know, but I hope that home-assistant will just work with the standard python package set in the future.

Very unlikely. We have a lot of Python applications, and for the larger ones we typically need to provide overrides.
