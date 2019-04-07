From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Sun, 07 Apr 2019 21:26:53 +0000
Message-ID: <57036.rc272852745@nixpkgs.nixlore.dev>
In-Reply-To: <57036.patch.d228a2d93f2d@nixpkgs.nixlore.dev>
References: <57036@nixpkgs.nixlore.dev> <57036.patch.d228a2d93f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036#discussion_r272852745
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -36,6 +36,36 @@ in
>          '';
>      };
>  
> +    services.minidlna.friendlyName = mkOption {
> +      type = types.str;
> +      default = "${config.networking.hostName} MiniDLNA";

I think you'll need a `defaultText` field as well containing something like
```
defaultText = "$HOSTNAME MiniDLNA"
```
otherwise the manual would have to be rebuilt for each host.
