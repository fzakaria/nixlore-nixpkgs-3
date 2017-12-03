From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Sun, 03 Dec 2017 08:14:36 +0000
Message-ID: <24986.rc154517129@nixpkgs.nixlore.dev>
In-Reply-To: <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r154517129
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +    hunspell
> +    isocodes
> +    pkgconfig
> +    xorg.libXtst
> +    xorg.libxkbfile
> +    libxkbcommon
> +    intltool
> +    glibcLocales

`pkgconfig`, `intltool` and `glibcLocales` are only needed for build itself (not linked or otherwise used in the final product) so they should be moved to `nativeBuildInputs`.
