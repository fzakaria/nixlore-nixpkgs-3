From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Wed, 05 Sep 2018 21:51:14 +0000
Message-ID: <45728.rc215437096@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215436481@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215436481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215437096
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -704,6 +704,42 @@ overrides = super: self: rec {
> [...]
>  </programlisting>
>    </para>
> +  <para>
> +    WeeChat allows to set defaults on startup using the <literal>--run-command</literal>.
> +    The <literal>configure</literal> method can be used to pass commands to the program:
> +<programlisting>weechat.override {
> +  configure = { availablePlugins, ... }: {
> +    plugins = builtins.attrValues availablePlugins;

Or is this actually the list of available plugins? If so, why have both that and the `availablePlugins` parameter?
