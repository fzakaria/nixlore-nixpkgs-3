From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Wed, 17 Oct 2018 01:49:18 +0000
Message-ID: <45030.rc225759524@nixpkgs.nixlore.dev>
In-Reply-To: <45030.rc225758903@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev> <45030.rc225758903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#discussion_r225759524
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -23,35 +23,42 @@
>  with stdenv.lib;
>  
>  assert (!libsOnly) -> kernel != null;

To be exact, use
```nix
assert !libsOnly -> kernel != null
```
