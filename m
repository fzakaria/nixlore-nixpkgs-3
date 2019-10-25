From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu-repo: init at 1.8.0
Date: Fri, 25 Oct 2019 21:05:36 +0000
Message-ID: <71992.rc339239091@nixpkgs.nixlore.dev>
In-Reply-To: <71992.patch.174bb7650422@nixpkgs.nixlore.dev>
References: <71992@nixpkgs.nixlore.dev> <71992.patch.174bb7650422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71992#discussion_r339239091
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mu-repo/default.nix b/pkgs/applications/misc/mu-repo/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +      "mu_repo_" + concatStringsSep "_" (splitVersion version);
> +    sha256 = "1dxfggzbhiips0ww2s93yba9842ycp0i3x2i8vvcx0vgicv3rv6f";
> +  };
> +
> +  checkInputs = [ pytest git ];
> +  checkPhase = "py.test mu_repo";
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
