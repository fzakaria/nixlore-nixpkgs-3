From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Thu, 27 Jun 2019 20:14:18 +0000
Message-ID: <63853.rc298350966@nixpkgs.nixlore.dev>
In-Reply-To: <63853.patch.8b976dbdb1d4@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev> <63853.patch.8b976dbdb1d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r298350966
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23028,6 +23028,8 @@ in
>  
>    fityk = callPackage ../applications/science/misc/fityk { };
>  
> +  galario = callPackage ../applications/science/astronomy/galario { };

This generally isn't done for python packages unless they have an executable binary. It's not particularly useful being able to request the installation of "some version of galario, built for some unspecified version of python" if you're going to want to import it as a python package from some other environment.
