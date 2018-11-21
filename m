From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ntp default restrictions
Date: Wed, 21 Nov 2018 19:23:18 +0000
Message-ID: <50762.rc235513150@nixpkgs.nixlore.dev>
In-Reply-To: <50762.patch.7b8b53938bd2@nixpkgs.nixlore.dev>
References: <50762@nixpkgs.nixlore.dev> <50762.patch.7b8b53938bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50762#discussion_r235513150
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
> @@ -58,7 +63,9 @@ in
>          type = types.listOf types.str;
>          description = ''
>            The restriction flags to be set on source.
> -          This allows peers to be added by ntpd from configured pool(s), but not by other means.
> +

Only this will give you a line break in the rendered docs:
```nix
''
  Some text
  </para>
  <para>
  Some more text after the line break
''
```
Same for the others
