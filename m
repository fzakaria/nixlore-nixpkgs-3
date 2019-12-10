From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maestral: 0.4.2 -> 0.6.1
Date: Tue, 10 Dec 2019 05:51:01 +0000
Message-ID: <75417.rc355853976@nixpkgs.nixlore.dev>
In-Reply-To: <75417.patch.0af1d3601449@nixpkgs.nixlore.dev>
References: <75417@nixpkgs.nixlore.dev> <75417.patch.0af1d3601449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75417#discussion_r355853976
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro5/default.nix b/pkgs/development/python-modules/pyro5/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pytest -k '${lib.concatMapStringsSep " and " (e: "not ${e}") ignoredTests}'
> +  '';
> +
> +  meta = with lib; {
> +    description = "Distributed object middleware for Python (RPC)";
> +    homepage = "https://github.com/irmen/Pyro5";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [];

please add yourself as maintainer if you're adding it :)
