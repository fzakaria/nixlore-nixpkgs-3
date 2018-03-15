From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos ddclient: support multiple domains and run via systemd timer
Date: Thu, 15 Mar 2018 19:40:06 +0000
Message-ID: <36864.rc174907846@nixpkgs.nixlore.dev>
In-Reply-To: <36864.patch.642c8a8d8dae@nixpkgs.nixlore.dev>
References: <36864@nixpkgs.nixlore.dev> <36864.patch.642c8a8d8dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36864#discussion_r174907846
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -75,9 +68,12 @@ with lib;
> [...]
> -        default = 600;
> -        type = int;
> -        description = "The interval at which to run the check and update.";
> +        default = "10min";
> +        type = str;
> +        description = ''
> +          The interval at which to run the check and update.
> +          See <command>man 7 systemd.time</command> for the format.

Instead of
```xml
See <command>man 7 systemd.time</command> for the format.
```
it is nicer to directly reference the document:
```xml
See
<citerefentry>
  <refentrytitle>systemd.time</refentrytitle>
  <manvolnum>7</manvolnum>
</citerefentry>
for the format.
```
