From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 11:11:51 +0000
Message-ID: <45728.rc215586809@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215437441@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215437441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215586809
X-GitHub-Login: Ma27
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

I'm not sure, but I'd even say that this is out of scope. This PR already includes script/config support for the package *and* a module and I'd say that splitting single scripts into their own metapackage should be done in a second PR.

Regarding the change itself: I'm definetely in favor of it, users don't need to know about the structure inside a given store path, they simply need to know their packages, furthermore this is way more readable IMHO.

Regarding backwards compatibility: I've seen several people using these packages, so I think that just moving them is a bad idea. Let's place them into `pkgs/top-level/aliases.nix` and print a deprecation warning if this attribute path is used.
