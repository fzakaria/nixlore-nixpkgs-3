From: "bene1618" <bene1618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Repaired pythonModules.qscintilla-qt5
Date: Wed, 23 Oct 2019 13:13:27 +0000
Message-ID: <71641.rc338038600@nixpkgs.nixlore.dev>
In-Reply-To: <71641.rc337888352@nixpkgs.nixlore.dev>
References: <71641@nixpkgs.nixlore.dev> <71641.rc337888352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71641#discussion_r338038600
X-GitHub-Login: bene1618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
> @@ -27,6 +27,8 @@ buildPythonPackage {
>      lndir ${pyqt5} $out
>      rm -rf "$out/nix-support"
>      cd Python
> +    sed -i configure.py \
> +      -e "s/qmake = {'CONFIG': 'qscintilla2'}/qmake = {'CONFIG': 'qscintilla2', 'QT': 'widgets', 'QT': 'printsupport'}/"

No, I haven't. Riverbank Computing, the developer, don't make it particularly easy to contribute. As far as I can see, they only host their code on their own webpage.
