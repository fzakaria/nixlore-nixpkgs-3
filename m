From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.nautilus-sendto: fix gettext setup
Date: Sat, 06 Jan 2018 12:31:22 +0000
Message-ID: <33519.c355743994@nixpkgs.nixlore.dev>
In-Reply-To: <33519@nixpkgs.nixlore.dev>
References: <33519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33519#issuecomment-355743994
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome-screenshot` does not really need `gobjectIntrospection`. It works because its setup hook adds `$out/share` to the environment: https://github.com/NixOS/nixpkgs/blob/6474e3bc837dfdd1c13f222559ad3a51198bc01b/pkgs/development/libraries/gobject-introspection/setup-hook.sh#L9

but the more specific [gettext setup hook](https://github.com/NixOS/nixpkgs/blob/6474e3bc837dfdd1c13f222559ad3a51198bc01b/pkgs/development/libraries/gettext/gettext-setup-hook.sh#L7) should be fixed instead. `envHooks` [were surpassed](https://github.com/NixOS/nixpkgs/issues/33458#issuecomment-355724805) by `addEnvHooks`.
