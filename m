From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 11:00:27 +0000
Message-ID: <45728.rc215583878@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215436481@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215436481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215583878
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

You're right, the terms `script` and `plugin` seem to be the same thing, I made the mistake several times as well.

However I don't think that it's needed to add another sentence here, when you have a look at the [WeeChat docs in the `nixpkgs` manual](https://github.com/NixOS/nixpkgs/blob/2eea92a1dc124e24744d57f53d9dbe10e85876e1/doc/package-notes.xml#L662), you'll see that how to configure and use `plugins` with the Nix package is explained in the previous paragraph.
