From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/orangefs: init at 2.9.7, add modules and test
Date: Wed, 25 Sep 2019 13:06:28 +0000
Message-ID: <67591.rc328109929@nixpkgs.nixlore.dev>
In-Reply-To: <67591.rc327438722@nixpkgs.nixlore.dev>
References: <67591@nixpkgs.nixlore.dev> <67591.rc327438722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67591#discussion_r328109929
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/orangefs/client.nix b/nixos/modules/services/network-filesystems/orangefs/client.nix
> @@ -0,0 +1,103 @@
> [...]
> +      requires = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +
> +      # Let service settle after network is online
> +      # and before mounts are done.
> +      # Otherwise client daemon may hang.
> +      preStart = "sleep 1";
> +      postStart = "sleep 1";

Calling the client core directly may solve the problem and remove the internal startup delay.

The service creates a unix datagram socket. Is there a way to track that with systemd?
