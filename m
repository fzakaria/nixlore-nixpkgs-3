From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cross lib foundation
Date: Sat, 22 Apr 2017 16:52:03 +0000
Message-ID: <25099.rc112813561@nixpkgs.nixlore.dev>
In-Reply-To: <25099.patch.863d79b36446@nixpkgs.nixlore.dev>
References: <25099@nixpkgs.nixlore.dev> <25099.patch.863d79b36446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25099#discussion_r112813561
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -87,6 +94,8 @@ let
>    stdenvBootstappingAndPlatforms = self: super: {
>      buildPackages = (if buildPackages == null then self else buildPackages)
>        // { recurseForDerivations = false; };
> +    __targetPackages = (if __targetPackages == null then self else __targetPackages)

Using `null` here seems kind of forced—what’s the difference to `[]`?
