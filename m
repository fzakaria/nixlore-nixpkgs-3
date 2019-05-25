From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvirc: init at 5.0.0
Date: Sat, 25 May 2019 11:11:14 +0000
Message-ID: <61976.rc287559540@nixpkgs.nixlore.dev>
In-Reply-To: <61976.patch.8adf033984fb@nixpkgs.nixlore.dev>
References: <61976@nixpkgs.nixlore.dev> <61976.patch.8adf033984fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61976#discussion_r287559540
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18660,6 +18660,8 @@ in
>      python3Packages = python36Packages;
>    };
>  
> +  kvirc = callPackage ../applications/networking/irc/kvirc { };

From section 9.15.2 of the nixpkgs manual:
> Call your application expression using libsForQt5.callPackage instead of callPackage. Import dependencies unqualified, i.e., qtbase not qt5.qtbase. Do not import a package set such as qt5 or libsForQt5.
