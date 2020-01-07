From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Tue, 07 Jan 2020 15:01:22 +0000
Message-ID: <76821.rc363789019@nixpkgs.nixlore.dev>
In-Reply-To: <76821.rc363574416@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev> <76821.rc363574416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#discussion_r363789019
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freeswitch.nix b/nixos/tests/freeswitch.nix
> @@ -0,0 +1,36 @@
> [...]
> +      services.freeswitch = {
> +        enable = true;
> +        configDir = {
> +          # mod_sofia is crashing FreeSWITCH with STUN when there is no internet connection
> +          # https://github.com/signalwire/freeswitch/issues/201#issuecomment-570196382
> +          "vars.xml" = (
> +            builtins.replaceStrings ["stun:stun.freeswitch.org"] ["192.168.0.1"] (
> +              builtins.readFile "${config.services.freeswitch.package}/etc/freeswitch/vars.xml"));

I removed ```builtins.readFile``` part. Is current approach allowed?
