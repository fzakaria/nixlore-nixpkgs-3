From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Wed, 27 Nov 2019 07:41:36 +0000
Message-ID: <73989.rc351131851@nixpkgs.nixlore.dev>
In-Reply-To: <73989.patch.b1c10bc8b225@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev> <73989.patch.b1c10bc8b225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#discussion_r351131851
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nfs/kerberos.nix b/nixos/tests/nfs/kerberos.nix
> @@ -0,0 +1,134 @@
> [...]
> +  };
> +
> +  testScript =
> +    ''
> +      server.succeed("mkdir -p /data/alice")
> +      server.succeed("chown alice:users /data/alice")
> +
> +      # set up kerberos database

the comments here that tell what happens on a higher level could all be `subtest`s, so this information even appears in the log.
