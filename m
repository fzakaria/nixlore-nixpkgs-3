From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-rerunfailures: 2.0.1 -> 4.0
Date: Tue, 09 Jan 2018 17:57:15 +0000
Message-ID: <33659.rc160480097@nixpkgs.nixlore.dev>
In-Reply-To: <33659.patch.c7eadc3ce9f4@nixpkgs.nixlore.dev>
References: <33659@nixpkgs.nixlore.dev> <33659.patch.c7eadc3ce9f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33659#discussion_r160480097
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3394,14 +3394,14 @@ in {
>    pytest-rerunfailures = buildPythonPackage rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
