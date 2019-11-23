From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Sat, 23 Nov 2019 23:01:41 +0000
Message-ID: <73989.rc349894409@nixpkgs.nixlore.dev>
In-Reply-To: <73989.patch.b1c10bc8b225@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev> <73989.patch.b1c10bc8b225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#discussion_r349894409
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nfs/kerberos.nix b/nixos/tests/nfs/kerberos.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +      # test nfs mount
> +      client.succeed("systemctl restart data.mount")
> +      client.wait_for_unit("data.mount")
> +      client.fail("echo bla >> /data/foo")
> +
> +      client.succeed("echo root_pw | kinit root", "echo bla >> /data/foo")
> +      server.succeed("test -e /data/foo")

Maybe use `wait_for_file` here
