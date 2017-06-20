From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.intelhex init at 2.1
Date: Tue, 20 Jun 2017 21:30:34 +0000
Message-ID: <26581.rc123101107@nixpkgs.nixlore.dev>
In-Reply-To: <26581.rc122601201@nixpkgs.nixlore.dev>
References: <26581@nixpkgs.nixlore.dev> <26581.rc122601201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26581#discussion_r123101107
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intelhex/default.nix b/pkgs/development/python-modules/intelhex/default.nix
> @@ -13,13 +13,6 @@ buildPythonPackage rec {
> [...]
>  
> -  # FAIL: test_xrange_longint (intelhex.test.TestXrangeLongInt)
> -  # AssertionError: OverflowError not raised
> -  #
> -  # Harmless test failure:
> -  #  https://github.com/bialix/intelhex/issues/14
> -  doCheck = false;
> -

It's my understanding that the test will only fail on 64-bit systems.  Please keep that in mind.
