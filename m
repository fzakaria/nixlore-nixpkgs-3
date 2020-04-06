From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Pantheon use mutter334
Date: Mon, 06 Apr 2020 04:27:58 +0000
Message-ID: <73906.rc403823561@nixpkgs.nixlore.dev>
In-Reply-To: <73906.rc403822452@nixpkgs.nixlore.dev>
References: <73906@nixpkgs.nixlore.dev> <73906.rc403822452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73906#discussion_r403823561
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix b/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix
> @@ -80,9 +81,20 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/elementary/session-settings/commit/39918f4ec64fa9ed5affa109d6a692b97ae4ff01.patch";
> +      sha256 = "0v2kqcsibymnslnnw4v67yh098znsrhrcycgxkw8vymvwlinc502";
> +    })
> +  ];
> +
>    nativeBuildInputs = [
> +    elementary-settings-daemon

my patch needs it https://github.com/elementary/session-settings/commit/39918f4ec64fa9ed5affa109d6a692b97ae4ff01.patch. version compare with the info from pkgconfig.
I consider that native
