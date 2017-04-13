From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small crossDrv fixes
Date: Thu, 13 Apr 2017 21:19:11 +0000
Message-ID: <24871.rc111489686@nixpkgs.nixlore.dev>
In-Reply-To: <24871.patch.bd45ec6416d9@nixpkgs.nixlore.dev>
References: <24871@nixpkgs.nixlore.dev> <24871.patch.bd45ec6416d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24871#discussion_r111489686
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -66,6 +66,6 @@ runCommand name
>      passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else null;
>    }
>    ''
> -    ${perl}/bin/perl -w ${./builder.pl}
> +    ${perl.nativeDrv or perl}/bin/perl -w ${./builder.pl}

Use `buildPackages.perl`.
