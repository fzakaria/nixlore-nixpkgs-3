From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: split out dnsutils & host binaries
Date: Mon, 26 Sep 2016 09:04:15 +0000
Message-ID: <18903.rc80433315@nixpkgs.nixlore.dev>
In-Reply-To: <18903.patch.8a80fe3f51d4@nixpkgs.nixlore.dev>
References: <18903@nixpkgs.nixlore.dev> <18903.patch.8a80fe3f51d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18903#discussion_r80433315
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2062,7 +2062,7 @@ in
>  
>    horst = callPackage ../tools/networking/horst { };
>  
> -  host = callPackage ../tools/networking/host { };
> +  host = bind.host;

Is a separate host package really required or could this package be deprecated in favor of dnsutils?
