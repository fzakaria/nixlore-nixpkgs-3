From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: base settings on example config
Date: Mon, 16 Mar 2020 17:44:26 +0000
Message-ID: <82584.rc393203017@nixpkgs.nixlore.dev>
In-Reply-To: <82584.rc392658144@nixpkgs.nixlore.dev>
References: <82584@nixpkgs.nixlore.dev> <82584.rc392658144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82584#discussion_r393203017
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -35,7 +44,25 @@ in
> [...]
> +          let
> +            # Settings extracted from the upstream example
> +            exampleSettings = builtins.fromJSON (
> +              builtins.readFile (
> +                pkgs.runCommand "example-dnscrypt-proxy.json" {} ''
> +                  ${pkgs.remarshal}/bin/toml2json ${pkgs.dnscrypt-proxy2.src}/dnscrypt-proxy/example-dnscrypt-proxy.toml > $out
> +                ''
> +              )

There is a test already: https://github.com/NixOS/nixpkgs/blob/74e4cb7ea4a32cecf70bb92f37fea66f3bcc1f15/nixos/tests/dnscrypt-proxy2.nix

The toml generated from the example config is 52 significant lines and has 5 keys/sections.  
The example config with comments etc. is 686 lines and gets updated every now and then when new features arrive https://github.com/DNSCrypt/dnscrypt-proxy/blob/master/dnscrypt-proxy/example-dnscrypt-proxy.toml

Remarshal is needed at least once anyways since there's no way to convert the settings attrset to TOML directly in Nix afaik.
