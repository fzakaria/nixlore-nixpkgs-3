From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 15:40:06 +0000
Message-ID: <54425.rc249495861@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249491591@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249491591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249495861
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/todo.nix b/pkgs/applications/version-management/sr-ht/todo.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchgit {
> +    url = "https://git.sr.ht/~sircmpwn/todo.sr.ht";
> +    rev = version;
> +    sha256 = "197bwhqjg1bkk825420813lqb1ycpn79qja95hpvwwcif396dhn9";
> +  };
> +
> +  patches = [
> +    ./env.patch

I can't seem to get the sitepackages for srht to show unless I explicitly specify `SRHT_PATH` but for it to get to `SRHT_PATH` I need to get rid of the first part in the if statement. https://git.sr.ht/~sircmpwn/git.sr.ht/tree/master/setup.py#L8

PYTHONPATH seems to be fine in the derivation, but `getsitepackages` only returns the python derivation's sitepackages.
