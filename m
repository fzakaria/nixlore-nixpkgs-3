From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Tue, 25 Feb 2020 14:13:20 +0000
Message-ID: <80113.rc383902754@nixpkgs.nixlore.dev>
In-Reply-To: <80113.patch.03e9184b587d@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.patch.03e9184b587d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r383902754
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
> @@ -0,0 +1,44 @@
> [...]
> +  options.services.stevenBlackHost = {
> +    enable = mkEnableOption "filtering hosts via StevenBlack's hosts file";
> +    flags = mkOption {
> +      description = ''
> +        Flags to passs while building the hosts file.
> +        Note that compress and skipstatichosts are passed by default.
> +        See also <link xlink:href="https://github.com/StevenBlack/hosts#command-line-options>here</link> for details.
> +        Note that options thet modify directly the hosts file or he global DNS cache will error out as the hosts file is first built in the standard nix sandbox.

```suggestion
        Note that options thet modify directly the hosts file or the global DNS cache will error out as the hosts file is first built in the standard nix sandbox.
```
