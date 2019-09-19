From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 16:15:08 +0000
Message-ID: <69088.rc326263029@nixpkgs.nixlore.dev>
In-Reply-To: <69088.rc326253981@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.rc326253981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326263029
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webmacs/default.nix b/pkgs/applications/networking/browsers/webmacs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    repo   = "webmacs";
> +    rev    = "d692ae8c2bf82cce854f34cb3d762932fe7fdc8b";
> +    fetchSubmodules = true;
> +    sha256 = "1hzb9341hybgrqcy1w20hshm6xaiby4wbjpjkigf4zq389407368";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    python3Packages.pyqt5_with_qtwebkit

Bingo! `setuptools` was missing. Thanks!

I'll try to clear up the huge exploratory mess I have locally, and submit a clean version.
