From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ring-daemon: init at 2017-07-11
Date: Tue, 11 Jul 2017 21:09:19 +0000
Message-ID: <27311.rc126808590@nixpkgs.nixlore.dev>
In-Reply-To: <27311.patch.484df87ab13f@nixpkgs.nixlore.dev>
References: <27311@nixpkgs.nixlore.dev> <27311.patch.484df87ab13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27311#discussion_r126808590
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix b/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix
> @@ -0,0 +1,133 @@
> +{ stdenv
> +, lib
> +, callPackage

`callPackage` is primarily intended to be used at the toplevel, not within package expressions, where explicit `import` is typically used instead.
