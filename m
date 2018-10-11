From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: check ruleset syntax during build
Date: Thu, 11 Oct 2018 10:09:34 +0000
Message-ID: <48201.rc224391182@nixpkgs.nixlore.dev>
In-Reply-To: <48201.rc224388148@nixpkgs.nixlore.dev>
References: <48201@nixpkgs.nixlore.dev> <48201.rc224388148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48201#discussion_r224391182
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -110,10 +110,15 @@ in
>        wantedBy = [ "multi-user.target" ];
>        reloadIfChanged = true;
>        serviceConfig = let
> +        # Check whether the file is syntactically valid
> +        checkedRulesetFile = pkgs.runCommand "nftables-rules-checked"
> +          { src = cfg.rulesetFile; }
> +          ''${pkgs.nftables}/bin/nft -c -f "$src" && cp $src $out'';

It also requires root because it open a netlink connection.

```
$ cat foo.nft
  table inet filter {
    chain input {
      type filter hook input priority 0;
      ct state established,related accept
      iif lo accept
      # ssh
      tcp dport {22, 22022} accept
    }
  }
$ nft -c -f foo.nft
foo.nft:1:1-2: Error: Could not process rule: Operation not permitted
table inet filter {
^^
foo.nft:2:9-13: Error: Could not process rule: Operation not permitted
  chain input {
        ^^^^^
foo.nft:7:15-25: Error: Could not process rule: Operation not permitted
    tcp dport {22, 22022} accept
              ^^^^^^^^^^^
foo.nft:4:5-39: Error: Could not process rule: Operation not permitted
    ct state established,related accept
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
foo.nft:5:5-17: Error: Could not process rule: Operation not permitted
    iif lo accept
    ^^^^^^^^^^^^^
foo.nft:7:5-32: Error: Could not process rule: Operation not permitted
    tcp dport {22, 22022} accept
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```
