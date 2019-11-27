From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Wed, 27 Nov 2019 15:05:43 +0000
Message-ID: <73989.rc351339175@nixpkgs.nixlore.dev>
In-Reply-To: <73989.rc351131851@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev> <73989.rc351131851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#discussion_r351339175
X-GitHub-Login: kwohlfahrt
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

I've changed most of the other ones. Here, this is really set-up code that is not related to the functionality under test. Is `subtest` intended for  this use as well?
