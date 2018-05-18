From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: custom config key types
Date: Fri, 18 May 2018 10:44:07 +0000
Message-ID: <40686.rc189230905@nixpkgs.nixlore.dev>
In-Reply-To: <40686.patch.05bc5fed2886@nixpkgs.nixlore.dev>
References: <40686@nixpkgs.nixlore.dev> <40686.patch.05bc5fed2886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40686#discussion_r189230905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -190,8 +212,8 @@ in
>          ForwardX11 ${if cfg.forwardX11 then "yes" else "no"}
>  
>          # Allow DSA keys for now. (These were deprecated in OpenSSH 7.0.)

This comment needs to be moved. But we should think about dropping DSA support by default.
