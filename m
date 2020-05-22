From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Fri, 22 May 2020 09:27:36 +0000
Message-ID: <88434.rc429141403@nixpkgs.nixlore.dev>
In-Reply-To: <88434.rc429117367@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev> <88434.rc429117367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#discussion_r429141403
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/haproxy.nix b/nixos/modules/services/networking/haproxy.nix
> @@ -60,15 +60,31 @@ with lib;
>        description = "HAProxy";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> +      reloadIfChanged = true;

The reload mechanism implemented here actually starts a completely new process, and kills the old one. The transition is implemented through a socket which forwards the sockets between the two processes. There is no shared memory between the two processes, only a few environment variables are passed from the old master process to the new binaries.

I have manually tested that the old binary is gone after reloading, and I can try to write a NixOS test for that if it is necessary (comparing binaries before/after reloading).
