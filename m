From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dipy: init at 1.1.1
Date: Wed, 25 Mar 2020 18:17:33 +0000
Message-ID: <83359.rc398071412@nixpkgs.nixlore.dev>
In-Reply-To: <83359.patch.42cf629738e8@nixpkgs.nixlore.dev>
References: <83359@nixpkgs.nixlore.dev> <83359.patch.42cf629738e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83359#discussion_r398071412
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dipy/default.nix b/pkgs/development/python-modules/dipy/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  checkInputs = [ pytest ];
> +
> +  # disable tests for now due to:
> +  #   - some tests require data download (see dipy/dipy/issues/2092);
> +  #   - running the tests manually causes a multiprocessing hang;
> +  #   - import weirdness when running the tests
> +  doCheck = false;

would still prefer tests... but it looks like their test suites require a lot of bootstrapping, so I'm fine with this
