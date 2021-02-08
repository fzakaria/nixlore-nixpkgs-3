From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Mon, 08 Feb 2021 23:59:16 +0000
Message-ID: <58962.rc572462307@nixpkgs.nixlore.dev>
In-Reply-To: <58962.patch.7765e95402f4@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev> <58962.patch.7765e95402f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#discussion_r572462307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/edb/default.nix b/pkgs/development/tools/misc/edb/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    # Avoid using leaveDotGit in the fetchFromGitHub options as it is non-deterministic.
> +    mkdir -p src/qhexview/.git
> +
> +    # Change default optional terminal program path to one that is more likely to work on NixOS.
> +    substituteInPlace ./src/Configuration.cpp --replace "/usr/bin/xterm" "xterm";
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
