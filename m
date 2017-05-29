From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Chromium bump
Date: Mon, 29 May 2017 09:04:40 +0000
Message-ID: <26200.rc118895708@nixpkgs.nixlore.dev>
In-Reply-To: <26200.patch.b746b4e1efc2@nixpkgs.nixlore.dev>
References: <26200@nixpkgs.nixlore.dev> <26200.patch.b746b4e1efc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26200#discussion_r118895708
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -130,7 +130,7 @@ let
>        }' gpu/config/gpu_control_list.cc
>  
>        patchShebangs .
> -    '' + optionalString (versionAtLeast version "52.0.0.0") ''
> +    '' + optionalString (versionAtLeast version "52.0.0.0" && !(versionAtLeast version "58.0.0.0")) ''

```nix
optionalString (versionAtLeast version "52.0.0.0" && versionOlder version "58.0.0.0")
```
