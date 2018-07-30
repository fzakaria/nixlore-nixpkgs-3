From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.reportlab: remove test files that require network for the tests to pass
Date: Mon, 30 Jul 2018 21:51:52 +0000
Message-ID: <44244.rc206334321@nixpkgs.nixlore.dev>
In-Reply-To: <44244.rc206329891@nixpkgs.nixlore.dev>
References: <44244@nixpkgs.nixlore.dev> <44244.rc206329891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44244#discussion_r206334321
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
> @@ -22,9 +22,13 @@ in buildPythonPackage rec {
>  
>    buildInputs = [ ft pillow ];
>  
> +  # Remove all the test files that require access to the internet to pass.

they were originally removed in 9558ab1ba933afda579dbfd986ea12718ac3b33f but I did some checking and they are failing the checkPhase executes `LC_ALL="en_US.UTF-8" ${python.interpreter} tests/runAll.py` but the tests upstream run from [within the tests folder](https://bitbucket.org/rptlab/reportlab/src/636c170214101a0d656bac95664dc63b0ebf60ef/appveyor.yml?at=default&fileviewer=file-view-default#appveyor.yml-90:91).

I'm going to do some testing and will rebase this and PTAL you.
