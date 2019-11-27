From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.cadquery: init at 2.0RC0 & cq-editor: init at 0.1RC1
Date: Wed, 27 Nov 2019 08:45:38 +0000
Message-ID: <66254.rc351154245@nixpkgs.nixlore.dev>
In-Reply-To: <66254.rc349901677@nixpkgs.nixlore.dev>
References: <66254@nixpkgs.nixlore.dev> <66254.rc349901677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66254#discussion_r351154245
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/cq-editor/default.nix b/pkgs/applications/graphics/cq-editor/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pytest-mock
> +    pytestcov
> +    pytest-repeat
> +    pytest-qt
> +  ];
> +
> +  postFixup = ''
> +    wrapQtApp "$out/bin/cq-editor"

It's been so long since I did this Qt stuff I'd forgotten some of it. Just reread https://nixos.org/nixpkgs/manual/#sec-language-qt and now I remember.

mkDerivationWith comes from libsForQt5.callpackage, and when you use mkDerivationWith you don't need to include wrapQtAppsHook.

The default wrapQtAppsHook ignores non-ELFs such as this python app, so I have to manually wrap it in postFixup.
