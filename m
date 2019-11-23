From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Sat, 23 Nov 2019 22:59:27 +0000
Message-ID: <73989.rc349894331@nixpkgs.nixlore.dev>
In-Reply-To: <73989.patch.b1c10bc8b225@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev> <73989.patch.b1c10bc8b225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#discussion_r349894331
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nfs/kerberos.nix b/nixos/tests/nfs/kerberos.nix
> @@ -0,0 +1,109 @@
> [...]
> +      server.succeed("kadmin.local ktadd nfs/server.nfs.test")
> +      server.succeed("systemctl start rpc-gssd.service rpc-svcgssd.service")
> +      for unit in ["gssd", "svcgssd"]:
> +          server.wait_for_unit(f"rpc-{unit}.service")
> +
> +      # start client
> +      client.succeed("systemctl start rpc-gssd.service")
> +      client.wait_for_unit(f"rpc-gssd.service")

The f-string is not needed here and in line 99.
