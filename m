From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtscreen: init at 0.3.1
Date: Sun, 06 Jan 2019 01:52:14 +0000
Message-ID: <53472.rc245493710@nixpkgs.nixlore.dev>
In-Reply-To: <53472.patch.dd8b87d7b601@nixpkgs.nixlore.dev>
References: <53472@nixpkgs.nixlore.dev> <53472.patch.dd8b87d7b601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53472#discussion_r245493710
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quamash/default.nix b/pkgs/development/python-modules/quamash/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ pyqt ];
> +
> +  disabled = !isPy3k;
> +
> +  # Tests trying to run windows tests
> +  doCheck = false;

I think we can skip that particular test in the pytest invocation.

Care to paste the output of this?
