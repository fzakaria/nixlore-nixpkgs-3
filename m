From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-setup fails to start
Date: Sat, 25 Apr 2020 01:39:47 +0000
Message-ID: <85515.c619299871@nixpkgs.nixlore.dev>
In-Reply-To: <85515@nixpkgs.nixlore.dev>
References: <85515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85515#issuecomment-619299871
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the issue is that [`giDiscoverSelf`](https://github.com/NixOS/nixpkgs/blob/9d73d285802b08b0c0082d8b9a91ad27613547aa/pkgs/development/libraries/gobject-introspection/setup-hook.sh#L21) that sets the `GI_TYPELIB_PATH` runs as `preFixup` hook so it runs after [`gappsWrapperArgsHook`](https://github.com/NixOS/nixpkgs/blob/9d73d285802b08b0c0082d8b9a91ad27613547aa/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L41) that needs it.
