From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: add "declarative package management" section
Date: Sun, 02 Jul 2017 12:05:35 +0000
Message-ID: <25955.rc125181637@nixpkgs.nixlore.dev>
In-Reply-To: <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
References: <25955@nixpkgs.nixlore.dev> <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25955#discussion_r125181637
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/configuration.xml b/doc/configuration.xml
> @@ -243,5 +243,218 @@ set of packages.
> [...]
> +      For this to work fully, you must also have this script sourced when you
> +      are logged in. Try adding something like this to your
> +      <filename>~/.profile</filename> file:
> +    </para>
> +
> +    <screen>
> +#!/bin/sh
> +if [ -d $HOME/.nix-profile/etc/profile.d ]; then

Not quoting $HOME makes baby Jezus cry. It's better to replace it with `~`.
