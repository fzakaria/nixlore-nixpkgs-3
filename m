From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Sun, 15 Dec 2019 04:05:25 +0000
Message-ID: <75680.rc357952063@nixpkgs.nixlore.dev>
In-Reply-To: <75680@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#discussion_r357952063
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9344,6 +9344,7 @@ in
>    } // (stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
>        stdenv = gcc6Stdenv; # with gcc-7: undefined reference to `__divmoddi4'
>    }));
> +  spidermonkey_52 = callPackage ../development/interpreters/spidermonkey/52.nix { };

I'm assuming it's fine to re-add until upstream switches to mozjs68?
