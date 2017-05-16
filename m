From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: Add Newline to KnownHostsText
Date: Tue, 16 May 2017 09:13:17 +0000
Message-ID: <25818.rc116691542@nixpkgs.nixlore.dev>
In-Reply-To: <25818.patch.d9df350695d3@nixpkgs.nixlore.dev>
References: <25818@nixpkgs.nixlore.dev> <25818.patch.d9df350695d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25818#discussion_r116691542
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -20,11 +20,11 @@ let
> [...]
>  
> -  knownHostsText = flip (concatMapStringsSep "\n") knownHosts
> +  knownHostsText = (flip (concatMapStringsSep "\n") knownHosts
>      (h: assert h.hostNames != [];
>        concatStringsSep "," h.hostNames + " "
>        + (if h.publicKey != null then h.publicKey else readFile h.publicKeyFile)
> -    );
> +    )) + "\n";

Instead of using both concatMapStringSep *and* adding a \n at the end, it would be simpler to just add a \n in the inner loop.
