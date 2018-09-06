From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 11:28:41 +0000
Message-ID: <45728.rc215590686@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215437441@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215437441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215590686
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

Scripts outside of the nix store would be an impurity that would make the config less portable. I see how it could be useful however, so if you want to support that its fine by me.
