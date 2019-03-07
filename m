From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csound-qt 0.9.6-beta2 -> 0.9.6-beta3, plus python-qt include changes
Date: Thu, 07 Mar 2019 02:13:24 +0000
Message-ID: <56050.rc263214090@nixpkgs.nixlore.dev>
In-Reply-To: <56050.patch.b75042bfbb89@nixpkgs.nixlore.dev>
References: <56050@nixpkgs.nixlore.dev> <56050.patch.b75042bfbb89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56050#discussion_r263214090
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16474,6 +16474,7 @@ in
>      python = python27;
>      qmake = qt59.qmake;
>      qtwebengine = qt59.qtwebengine;
> +    qtxmlpatterns=pkgs.qt59.qtxmlpatterns;

I guess `csound-qt` should just use `libsForQt59.callPackage` instead of these three lines.
