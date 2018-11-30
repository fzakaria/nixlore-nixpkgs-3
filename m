From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: create service
Date: Fri, 30 Nov 2018 18:24:46 +0000
Message-ID: <38665.rc237956141@nixpkgs.nixlore.dev>
In-Reply-To: <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
References: <38665@nixpkgs.nixlore.dev> <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665#discussion_r237956141
X-GitHub-Login: thoughtpolice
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

CockroachDB comes with a new `workload` subsystem in 2.1. I think having these tests do a cluster-wide workload test (say, for 1 minute) would be much better (and hopefully rattle out bugs on new platforms, like `aarch64`)
