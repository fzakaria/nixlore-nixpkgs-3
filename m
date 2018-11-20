From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ntp default restrictions
Date: Tue, 20 Nov 2018 16:08:22 +0000
Message-ID: <50762.rc235066371@nixpkgs.nixlore.dev>
In-Reply-To: <50762.patch.7b8b53938bd2@nixpkgs.nixlore.dev>
References: <50762@nixpkgs.nixlore.dev> <50762.patch.7b8b53938bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50762#discussion_r235066371
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
> @@ -36,9 +40,34 @@ in
> [...]
> +
> +      restrictDefault = mkOption {
> +        type = types.listOf types.str;
> +        description = ''
> +          The restriction flags to be set by default.
> +
> +          The default flags prevent external hosts from using ntpd as a DDoS
> +          reflector, seting system time, and querying OS/ntpd version.

```suggestion
          reflector, setting system time, and exposing OS/NTPD version.
```
