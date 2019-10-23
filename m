From: "bene1618" <bene1618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Repaired pythonModules.qscintilla-qt5
Date: Wed, 23 Oct 2019 12:27:23 +0000
Message-ID: <71641.rc338015914@nixpkgs.nixlore.dev>
In-Reply-To: <71641.rc337886199@nixpkgs.nixlore.dev>
References: <71641@nixpkgs.nixlore.dev> <71641.rc337886199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71641#discussion_r338015914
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

OK, I used `substituteInPlace` instead.
