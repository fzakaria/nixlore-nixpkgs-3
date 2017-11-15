From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nghttpx: add module for the nghttpx proxy server
Date: Wed, 15 Nov 2017 16:04:36 +0000
Message-ID: <31680.rc151170796@nixpkgs.nixlore.dev>
In-Reply-To: <31680.rc151115472@nixpkgs.nixlore.dev>
References: <31680@nixpkgs.nixlore.dev> <31680.rc151115472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31680#discussion_r151170796
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -300,6 +300,7 @@
>        kanboard = 281;
>        pykms = 282;
>        kodi = 283;
> +      nghttpx = 284;

The ssl context is created before privileges are dropped. So uid/gid numbers are not relevant for loading certificates: https://github.com/nghttp2/nghttp2/blob/master/src/shrpx_worker_process.cc#L538
