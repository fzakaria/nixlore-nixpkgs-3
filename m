From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrome-export: init at 2.0.2
Date: Tue, 18 Jun 2019 02:07:26 +0000
Message-ID: <63371.rc294585314@nixpkgs.nixlore.dev>
In-Reply-To: <63371.rc294516557@nixpkgs.nixlore.dev>
References: <63371@nixpkgs.nixlore.dev> <63371.rc294516557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63371#discussion_r294585314
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24154,6 +24154,10 @@ in
>    vdrPlugins = recurseIntoAttrs (callPackages ../applications/video/vdr/plugins.nix { });
>    wrapVdr = callPackage ../applications/video/vdr/wrapper.nix {};
>  
> +  chrome-export = callPackage ../tools/misc/chrome-export {
> +    python = python37;

OK, thanks. I’ve updated (and squashed and rebased against the latest master).
