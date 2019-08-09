From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/isync: init
Date: Fri, 09 Aug 2019 03:33:46 +0000
Message-ID: <58088.rc312318675@nixpkgs.nixlore.dev>
In-Reply-To: <58088.patch.4e25ace5b1a2@nixpkgs.nixlore.dev>
References: <58088@nixpkgs.nixlore.dev> <58088.patch.4e25ace5b1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58088#discussion_r312318675
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/isync.nix b/nixos/modules/services/mail/isync.nix
> @@ -0,0 +1,72 @@
> [...]
> +      example = literalExample "[ pkgs.pass pkgs.bash pkgs.notmuch ]";
> +      description = "List of derivations to put in Isync's path.";
> +    };
> +
> +    onCalendar = mkOption {
> +      type = types.str;
> +      default = "*:0/3"; # every 3 minutes
> +      description = "How often is isync started. Default is '*:0/3' meaning every 3 minutes. See systemd.time(7) for more information about the format.";

There's `<literal>foo</literal>` for literal strings, and there's this incantation for man page references: `<citerefentry><refentrytitle>man</refentrytitle><manvolnum>1</manvolnum></citerefentry>`
