From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Tue, 08 Sep 2020 11:26:09 +0000
Message-ID: <86225.rc484843948@nixpkgs.nixlore.dev>
In-Reply-To: <86225.patch.ebd199184d72@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev> <86225.patch.ebd199184d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#discussion_r484843948
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/proxychains.nix b/nixos/modules/programs/proxychains.nix
> @@ -0,0 +1,161 @@
> [...]
> +    };
> +
> +    programs.proxychains.proxies = mkIf config.services.tor.client.enable
> +      (mkDefault {
> +        torproxy = {
> +          type = "socks4";
> +          host = "127.0.0.1";
> +          port = 9050;

And this should probably be set like
```nix
mkIf config.services.tor.client.enable {
  torproxy = mkDefault {
    type = "socks4";
    host = "127.0.0.1";
    port = 9050;
  };
}
```

Otherwise specifying any other proxy would clear this one.
