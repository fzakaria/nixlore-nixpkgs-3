From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Sun, 08 Nov 2020 15:52:38 +0000
Message-ID: <85567.rc519442840@nixpkgs.nixlore.dev>
In-Reply-To: <85567.patch.94391fce1d5c@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.patch.94391fce1d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r519442840
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -235,7 +235,16 @@ php.override {
>         Be aware that backwards state migrations are not supported by Deluge.
>       </para>
>     </listitem>
> -
> +   <listitem>
> +     <para>
> +       Add option <literal>services.nginx.enableSandbox</literal> to starting Nginx web server with additional sandbox/hardening options.
> +       By default, write access to <literal>services.nginx.stateDir</literal> is allowed. To allow writing to other folders,

I think that the release notes should also have mentioned that due to the added `ProtectHome = mkDefault true;`, nginx can no longer serve files from users' home directories.

It's not uncommon to serve subdirectories of home directories publicly (e.g. `/home/*/public_html/`), and this change breaks that without any mention.
