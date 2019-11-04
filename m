From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: add patch for CVE-2019-13720
Date: Mon, 04 Nov 2019 20:55:31 +0000
Message-ID: <72794.rc342265461@nixpkgs.nixlore.dev>
In-Reply-To: <72794.patch.00ac18cdea8b@nixpkgs.nixlore.dev>
References: <72794@nixpkgs.nixlore.dev> <72794.patch.00ac18cdea8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72794#discussion_r342265461
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -79,6 +79,15 @@ let
> [...]
> +      # patch for CVE-2019-13720, can be removed when it is included in the next upstream release
> +      # https://bugreports.qt.io/browse/QTBUG-1019226
> +      (fetchpatch {
> +        chromium/third_party/blink/renderer/modules/webaudio/convolver_node.cc
> +        name = "qtwebengine-CVE-2019-13720.patch";
> +        url = "https://code.qt.io/cgit/qt/qtwebengine-chromium.git/patch/?id=d6e5fc10";
> +        sha256 = "0fa4c9silihsawhnlaknbcg28rqp53dy79azsfy6qzgyic27m2b5";
> +        postFetch = "sed 's;chromium/third_party/blink/renderer/modules/webaudio/convolver_node.cc;src/tird_party/&;' -i $out";

Watch out: there is a typo in "tird_party"
