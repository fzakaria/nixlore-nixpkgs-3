From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg bin alias output
Date: Sat, 28 Jul 2018 22:20:24 +0000
Message-ID: <44133.rc205955326@nixpkgs.nixlore.dev>
In-Reply-To: <44133.patch.7fd0d020a559@nixpkgs.nixlore.dev>
References: <44133@nixpkgs.nixlore.dev> <44133.patch.7fd0d020a559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44133#discussion_r205955326
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
> @@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/{bin,libexec/yarn/}
>      cp -R . $out/libexec/yarn
>      makeWrapper $out/libexec/yarn/bin/yarn.js $out/bin/yarn
> +    makeWrapper $out/libexec/yarn/bin/yarn.js $out/bin/yarnpkg

Would symlinks work for both cases?
