From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat-matrix: 0.1.0 -> 0.2.0
Date: Tue, 16 Jun 2020 19:57:21 +0000
Message-ID: <87640.rc441106488@nixpkgs.nixlore.dev>
In-Reply-To: <87640.patch.50a487d8fe92@nixpkgs.nixlore.dev>
References: <87640@nixpkgs.nixlore.dev> <87640.patch.50a487d8fe92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87640#discussion_r441106488
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
> @@ -20,15 +20,17 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "poljar";
>      repo = "weechat-matrix";
> -    rev = "65a5db7291439b6132e35e8cc09ed901614fabf6";
> -    sha256 = "0m3k5vrv5ab1aw1mjd0r8d71anwqzvncvv9v5zx9xp1i188sdm8x";
> +    rev = version;
> +    hash = "sha256-qsTdF9mGHac4rPs53mgoOElcujicRNXbJ7GsoptWSGc=";

Unfortunately, this syntax of setting hashes is valid only with versions of nix more recent than the current support level of nixpkgs, so unless I've missed us bumping it it's not possible to merge this as-is :/ 

When you get to changing this to a `sha256 =` hash, feel free to ping me! :)
