From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 3.2.1
Date: Sun, 06 Jan 2019 12:38:16 +0000
Message-ID: <48726.rc245507115@nixpkgs.nixlore.dev>
In-Reply-To: <48726.patch.8592fffcbc40@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev> <48726.patch.8592fffcbc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726#discussion_r245507115
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyuca/default.nix b/pkgs/development/python-modules/pyuca/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1clk53mbw232wmwpa1sz73asl82ar89hg34h306qrw178vkjyf4a";
> +  };
> +
> +  checkPhase = ''
> +    python ./test.py

`${python.interpreter}`
