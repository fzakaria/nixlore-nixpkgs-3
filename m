From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Fri, 04 May 2018 09:33:18 +0000
Message-ID: <35063.rc186032410@nixpkgs.nixlore.dev>
In-Reply-To: <35063.rc186032107@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev> <35063.rc186032107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#discussion_r186032410
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
> @@ -1,26 +0,0 @@
> [...]
> -  };
> -
> -  buildInputs = [makeWrapper nodejs];
> -
> -  installPhase = ''
> -    mkdir -p $out/{bin,libexec/yarn/}
> -    cp -R . $out/libexec/yarn
> -    makeWrapper $out/libexec/yarn/bin/yarn.js $out/bin/yarn

This `makeWrapper` call also does not work on macOS because shebangs executables are not allowed to be scripts itself. It should use the nodejs binary instead for wrapping.
