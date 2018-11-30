From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: create service
Date: Fri, 30 Nov 2018 22:07:21 +0000
Message-ID: <38665.rc238017475@nixpkgs.nixlore.dev>
In-Reply-To: <38665.rc237956141@nixpkgs.nixlore.dev>
References: <38665@nixpkgs.nixlore.dev> <38665.rc237956141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665#discussion_r238017475
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cockroachdb.nix b/nixos/tests/cockroachdb.nix
> @@ -0,0 +1,24 @@
> +import ./make-test.nix ({ pkgs, ...} : {
> +  name = "cockroachdb";
> +  meta = with pkgs.stdenv.lib.maintainers; {
> +    maintainers = [ ];
> +  };
> +
> +  nodes = {

I think this might be overkill for `nixpkgs` CI, depending on the exact specifics of `workload`. The test I wrote is simply to boot a cluster and verify it's working at all, mainly the systemd configuration. I think sniffing for arch problems is probably better handled upstream.
