From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mesa: init at 0.8.6
Date: Thu, 17 Oct 2019 12:34:07 +0000
Message-ID: <71244.rc335976192@nixpkgs.nixlore.dev>
In-Reply-To: <71244.patch.0a6d8d93027e@nixpkgs.nixlore.dev>
References: <71244@nixpkgs.nixlore.dev> <71244.patch.0a6d8d93027e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71244#discussion_r335976192
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mesa/default.nix b/pkgs/development/python-modules/mesa/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  preCheck = ''
> +    cat > conftest.py <<EOF
> +    import sys
> +    collect_ignore_glob = ["examples/*"]
> +    EOF
> +  '';
> +
> +  checkInputs = [ pytest pytestCheckHook ];

whn adding the hook we also need to pass `dontUseSetuptoolsCheck = true;` as it will otherwise try to run two phases.
