From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elisa: 0.1 -> 0.1.80
Date: Fri, 15 Jun 2018 18:34:21 +0000
Message-ID: <42062.rc195829001@nixpkgs.nixlore.dev>
In-Reply-To: <42062.patch.af507b6569f6@nixpkgs.nixlore.dev>
References: <42062@nixpkgs.nixlore.dev> <42062.patch.af507b6569f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42062#discussion_r195829001
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/elisa/default.nix b/pkgs/applications/audio/elisa/default.nix
> @@ -12,7 +12,7 @@ mkDerivation rec {
>    src = fetchFromGitHub {
>      owner  = "KDE";
>      repo   = "elisa";
> -    rev    = version;
> +    rev    = "v${version}";

That's not the issue: `rev = version;` works fine. It fails at installPhase because it tries to `rmdir` a non-empty dir.
