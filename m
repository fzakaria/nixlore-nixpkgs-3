From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero: tighten the sandbox
Date: Fri, 01 Jan 2027 19:26:20 +0000
Message-ID: <596832.rc5118471662@nixpkgs.nixlore.dev>
In-Reply-To: <596832.rc5018982797@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev> <596832.rc5018982797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832#discussion_r5118471662
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101192620.vvXeCCFt9sD7Gh82LzQ7rJvXZpaffLBHvSCa8UaH1vI@z>

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -12,6 +12,23 @@ let
>  
>    login = (cfg.rpc.user != null && cfg.rpc.password != null);
>  
> +  # Everything monerod ever writes - the generated config, the chain and, since

Hmm, probably needs some easily discoverable documentation then. I ad-hoc don't know how to do that bind mounting (reliably) myself...

(At least the hint of being able to use bind mounts to archive this should go somewhere, people can google the rest)
