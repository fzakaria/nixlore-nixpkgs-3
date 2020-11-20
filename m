From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Fri, 20 Nov 2020 12:31:42 +0000
Message-ID: <85550.rc527660535@nixpkgs.nixlore.dev>
In-Reply-To: <85550.patch.7eacbbf852fb@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev> <85550.patch.7eacbbf852fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#discussion_r527660535
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/forked-daapd.nix b/nixos/tests/forked-daapd.nix
> @@ -0,0 +1,44 @@
> +import ./make-test-python.nix ({ pkgs, ... }:
> +
> +let
> +  configDir = "/var/lib/foobar";

`foobar` is not a helpful name. I think you only specify it to refer to it later, but it would still be nice to have something like `"/var/lib/forked-daapd"` here.
