From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Sat, 25 Jul 2020 22:24:06 +0000
Message-ID: <75584.rc460452419@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc460443627@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc460443627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r460452419
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.xml b/nixos/doc/manual/development/settings-options.xml
> @@ -0,0 +1,169 @@
> [...]
> + <title>Options for Program Settings</title>
> +
> + <para>
> +   Many programs have configuration files where program-specific settings can be declared. File formats can be separated into two categories:
> +   <itemizedlist>
> +     <listitem>
> +       <para>
> +         Nix-representable ones: These can trivially be mapped to a subset of Nix syntax. E.g. JSON is an example, since its values like <literal>{"foo":{"bar":10}}</literal> can be mapped directly to Nix: <literal>{ foo = { bar = 10; }; }</literal>. Other examples are INI, YAML and TOML. The following section explains the convention for these settings.

I see. The only alternative that would make both github code review and diffs happy is to use
break on every sentence instead of each paragraph. No idea if our xmlformatter even would have an option for that.
