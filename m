From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ejabberd: refactor module, add test
Date: Wed, 17 Apr 2019 17:13:06 +0000
Message-ID: <59731.rc276346304@nixpkgs.nixlore.dev>
In-Reply-To: <59731.rc276083437@nixpkgs.nixlore.dev>
References: <59731@nixpkgs.nixlore.dev> <59731.rc276083437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59731#discussion_r276346304
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ejabberd.nix b/nixos/tests/ejabberd.nix
> @@ -0,0 +1,303 @@
> +import ./make-test.nix {
> +  name = "ejabberd";
> +  nodes = {
> +    client = { nodes, pkgs, ... }: {
> +      environment.systemPackages = let
> +        sendMessage = pkgs.writeScriptBin "send-message" ''
> +          #!/usr/bin/env python3

It's not a necessity because both ways work fine. However, it would be nice to have a single file for the script.
