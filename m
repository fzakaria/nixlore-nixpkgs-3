From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Sun, 24 Nov 2019 18:20:21 +0000
Message-ID: <73989.rc349938466@nixpkgs.nixlore.dev>
In-Reply-To: <73989.patch.0dce66a6ec4e@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev> <73989.patch.0dce66a6ec4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#discussion_r349938466
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -187,8 +187,9 @@ in
>    networkingProxy = handleTest ./networking-proxy.nix {};
>    nextcloud = handleTest ./nextcloud {};
>    nexus = handleTest ./nexus.nix {};
> -  nfs3 = handleTest ./nfs.nix { version = 3; };
> -  nfs4 = handleTest ./nfs.nix { version = 4; };
> +  # TODO: Test nfsv3 + Kerberos
> +  nfs3 = handleTest ./nfs/simple.nix { version = 3; };
> +  nfs4 = handleTest ./nfs { version = 4 };

You're missing a semicolon here.
