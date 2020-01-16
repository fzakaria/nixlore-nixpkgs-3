From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Thu, 16 Jan 2020 15:33:36 +0000
Message-ID: <76821.rc367485700@nixpkgs.nixlore.dev>
In-Reply-To: <76821.patch.0a43e431ca85@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev> <76821.patch.0a43e431ca85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#discussion_r367485700
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/freeswitch.nix b/nixos/modules/services/misc/freeswitch.nix
> @@ -0,0 +1,101 @@
> [...]
> +          See <link xlink:href="https://freeswitch.org/confluence/display/FREESWITCH/Default+Configuration">FreeSWITCH documentation</link> for more info.
> +          Also check available templates in <link xlink:href="https://github.com/signalwire/freeswitch/tree/master/conf">FreeSWITCH repository</link>.
> +        '';
> +      };
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.freeswitch;
> +        defaultText = "pkgs.freeswitch";

`defaultText` here should use `literalExample` too
