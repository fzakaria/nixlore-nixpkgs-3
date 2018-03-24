From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slstatus: init at unstable-2018-03-28
Date: Sat, 24 Mar 2018 17:16:50 +0000
Message-ID: <37706.rc176914686@nixpkgs.nixlore.dev>
In-Reply-To: <37706.patch.f51e6696eb63@nixpkgs.nixlore.dev>
References: <37706@nixpkgs.nixlore.dev> <37706.patch.f51e6696eb63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37706#discussion_r176914686
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4802,6 +4802,10 @@ with pkgs;
>  
>    slsnif = callPackage ../tools/misc/slsnif { };
>  
> +  slstatus = callPackage ../applications/misc/slstatus {
> +    conf = config.slstatus.conf or null;

I like this idea, and I see `config` being used in other places throughout nixpkgs, but I'm not sure whether I understand the purpose, because it's just as easy to use `slstatus.override { configFile = ./foobar.def.h; }` instead
