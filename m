From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 06 Aug 2019 00:08:38 +0000
Message-ID: <65397.rc310837426@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309771344@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309771344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r310837426
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +  listAliases = pkgs.writeText "list_aliases.tt2" ''
> +    #--- [% list.name %]@[% list.domain %]: list transport map created at [% date %]
> +    [% list.name %]@[% list.domain %] sympa:[% list.name %]@[% list.domain %]
> +    [% list.name %]-request@[% list.domain %] sympa:[% list.name %]-request@[% list.domain %]
> +    [% list.name %]-editor@[% list.domain %] sympa:[% list.name %]-editor@[% list.domain %]
> +    #[% list.name %]-subscribe@[% list.domain %] sympa:[% list.name %]-subscribe@[%list.domain %]
> +    [% list.name %]-unsubscribe@[% list.domain %] sympa:[% list.name %]-unsubscribe@[% list.domain %]
> +    [% list.name %][% return_path_suffix %]@[% list.domain %] sympabounce:[% list.name %]@[% list.domain %]

Same, from the install guide: https://sympa-community.github.io/manual/install/configure-mail-server-postfix.html#virtual-domain-setting
