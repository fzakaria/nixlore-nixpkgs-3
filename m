From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 11:22:13 +0000
Message-ID: <45728.rc215589254@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215437441@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215437441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215589254
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -704,6 +704,42 @@ overrides = super: self: rec {
> [...]
> +    of WeeChat allows <literal>Nix</literal> to generate packages that autoconfigure themselves.
> +    Furthermore it's possible to declaratively specify scripts to be loaded on startup:
> +<programlisting>weechat.override {
> +  configure = { availablePlugins, ... }: {
> +    plugins = builtins.attrValues availablePlugins;
> +
> +    scripts = [
> +      "${pkgs.weechat-xmpp}/share/jabber.py"

Oh I should've read your entire comment first. If you've seen people using them already you could keep the current structure but also add a symlink to a standardized location (and the alias).
