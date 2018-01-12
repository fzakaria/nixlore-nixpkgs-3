From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python: remove unneeded name attributes, remove rec, make afew an application
Date: Fri, 12 Jan 2018 14:49:23 +0000
Message-ID: <33758.rc161240096@nixpkgs.nixlore.dev>
In-Reply-To: <33758.rc161157436@nixpkgs.nixlore.dev>
References: <33758@nixpkgs.nixlore.dev> <33758.rc161157436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33758#discussion_r161240096
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/afew/default.nix b/pkgs/applications/networking/mailreaders/afew/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "121w7bd53xyibllxxbfykjj76n81kn1vgjqd22izyh67y8qyyk5r";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [
> +    setuptools_scm pythonPackages.notmuch chardet
> +  ] ++ stdenv.lib.optional (!pythonPackages.isPy3k) subprocess32;
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = "${version}";

seems like this isn't required anymore at all, as we're fetching from pypi - and setuptools_scm is able to figure out the version on its own
