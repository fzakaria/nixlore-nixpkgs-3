From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 06:23:21 +0000
Message-ID: <45728.rc215507574@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215436481@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215436481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215507574
X-GitHub-Login: Ma27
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

this is the original purpose of the `configure` parameter. You override weechat and tell it which plugins to use (or override one, e.g. use Python with several modules loaded).
This is still needed if you specify `configure` (which is why I added this line to the docs to provide a working example), but this was implemented before.
