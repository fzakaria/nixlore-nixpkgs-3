From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 11:21:34 +0000
Message-ID: <45728.rc215589084@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215437441@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215437441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215589084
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

Yeah as I said, its not a must-have for this PR. But do consider that changing it afterwards would be harder because of backwards compatibility considerations. Once users start using `scripts = <list of store paths>`, it would be harder to change that. Also I would assume that there currently are not many users of the already packaged scripts (considering the lack of support in actually loading them). So changes are still easy but will get less so over time.

Regarding the scope of this PR: I'm honestly not entirely convinced by the usefulness of the service module, but I'm fine with it if you think its useful.
