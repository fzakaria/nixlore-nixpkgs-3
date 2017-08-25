From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: fix dependency requirement
Date: Fri, 25 Aug 2017 00:44:05 +0000
Message-ID: <28511.rc135163472@nixpkgs.nixlore.dev>
In-Reply-To: <28511.rc134892924@nixpkgs.nixlore.dev>
References: <28511@nixpkgs.nixlore.dev> <28511.rc134892924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28511#discussion_r135163472
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mitmproxy/default.nix b/pkgs/tools/networking/mitmproxy/default.nix
> @@ -21,6 +21,8 @@ python3Packages.buildPythonPackage rec {
>      })
>    ];
> 
> +  postPatch = "sed -i 's|<4.5|<4.6|' setup.py";

I added a patch.
