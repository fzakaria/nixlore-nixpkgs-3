From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Sat, 23 Nov 2019 22:56:59 +0000
Message-ID: <73989.rc349894238@nixpkgs.nixlore.dev>
In-Reply-To: <73989.patch.b1c10bc8b225@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev> <73989.patch.b1c10bc8b225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#discussion_r349894238
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nfs/kerberos.nix b/nixos/tests/nfs/kerberos.nix
> @@ -0,0 +1,109 @@
> [...]
> +      for unit in ["gssd", "svcgssd"]:
> +          server.wait_for_unit(f"rpc-{unit}.service")
> +
> +      # start client
> +      client.succeed("systemctl start rpc-gssd.service")
> +      client.wait_for_unit(f"rpc-gssd.service")
> +
> +      # add principals to server keytab

This should be "client"
