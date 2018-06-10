From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC/RDY] flent: add manpage + init http-getter
Date: Sun, 10 Jun 2018 21:21:55 +0000
Message-ID: <41614.rc194270876@nixpkgs.nixlore.dev>
In-Reply-To: <41614.patch.e96ce01e766a@nixpkgs.nixlore.dev>
References: <41614@nixpkgs.nixlore.dev> <41614.patch.e96ce01e766a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41614#discussion_r194270876
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flent/default.nix b/pkgs/applications/networking/flent/default.nix
> @@ -1,4 +1,33 @@
> -{ stdenv, buildPythonApplication, fetchFromGitHub, matplotlib, netperf, procps, pyqt5 }:
> +{ stdenv, buildPythonApplication, fetchFromGitHub, matplotlib, netperf, procps, pyqt5
> +, makeWrapper, iperf2
> +, withMan ? true, sphinx ? null

I don't think it's worth making the manual optional. Doesn't take long to build (and hydra does it for you anyway), and it's put in a separate output. So I suggest to remove this option and always build the manual, which is the de-facto standard in nixpkgs.
