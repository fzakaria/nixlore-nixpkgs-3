From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnote: init at 2.5
Date: Sun, 26 May 2019 02:46:16 +0000
Message-ID: <61979.rc287579979@nixpkgs.nixlore.dev>
In-Reply-To: <61979.patch.07cac4f9bec7@nixpkgs.nixlore.dev>
References: <61979@nixpkgs.nixlore.dev> <61979.patch.07cac4f9bec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61979#discussion_r287579979
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23706,6 +23706,8 @@ in
>  
>    ib-controller = callPackage ../applications/office/ib/controller { jdk=oraclejdk8; };
>  
> +  vnote = callPackage ../applications/office/vnote { };

From the nixpkgs manual:

> Call your application expression using libsForQt5.callPackage instead of callPackage. Import dependencies unqualified, i.e., qtbase not qt5.qtbase. Do not import a package set such as qt5 or libsForQt5.
