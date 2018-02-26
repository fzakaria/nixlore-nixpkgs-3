From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/ceph: Add a service module that enables the configuration of ceph through nixos
Date: Mon, 26 Feb 2018 21:34:59 +0000
Message-ID: <35299.rc170743275@nixpkgs.nixlore.dev>
In-Reply-To: <35299.rc170714168@nixpkgs.nixlore.dev>
References: <35299@nixpkgs.nixlore.dev> <35299.rc170714168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35299#discussion_r170743275
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -0,0 +1,362 @@
> [...]
> +      daemons = mkOption {
> +        type = with types; listOf str;
> +        default = [];
> +        example = ''
> +          [ "0" "1" ];
> +        '';
> +        description = ''
> +          A list of rados gateway daemons that should have a service created.

I actually had a hard time wording that and just decided to write something at the time and continue with the rest of the module, honestly.

I'm open to suggestions of better wording, the wording isn't just imperative, it sounds wonky.
