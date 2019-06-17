From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrome-export: init at 2.0.2
Date: Mon, 17 Jun 2019 21:03:54 +0000
Message-ID: <63371.rc294516557@nixpkgs.nixlore.dev>
In-Reply-To: <63371.patch.b20cdceaecbe@nixpkgs.nixlore.dev>
References: <63371@nixpkgs.nixlore.dev> <63371.patch.b20cdceaecbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63371#discussion_r294516557
X-GitHub-Login: mmahut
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

Please use ``disabled = pythonOlder "3.7"`` in case this package works only with python37.
