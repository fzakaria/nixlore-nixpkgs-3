From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pysc2: init at 1.2
Date: Mon, 13 Nov 2017 17:03:05 +0000
Message-ID: <30552.rc150601952@nixpkgs.nixlore.dev>
In-Reply-To: <30552.patch.6a70e7f7c84e@nixpkgs.nixlore.dev>
References: <30552@nixpkgs.nixlore.dev> <30552.patch.6a70e7f7c84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30552#discussion_r150601952
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysc2/default.nix b/pkgs/development/python-modules/pysc2/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --subst-var-by 'sc2path' '${sc2-headless}'
> +  '';
> +
> +  propagatedBuildInputs = [
> +    absl-py
> +    enum34
> +    future
> +    mock

Does it need mock during runtime? Its quite unlikely. Remember, `install_requires` goes here. `tests_require` goes to `checkInputs`
