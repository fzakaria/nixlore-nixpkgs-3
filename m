From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu-repo: init at 1.8.0
Date: Fri, 25 Oct 2019 21:05:27 +0000
Message-ID: <71992.rc339239043@nixpkgs.nixlore.dev>
In-Reply-To: <71992.patch.174bb7650422@nixpkgs.nixlore.dev>
References: <71992@nixpkgs.nixlore.dev> <71992.patch.174bb7650422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71992#discussion_r339239043
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mu-repo/default.nix b/pkgs/applications/misc/mu-repo/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildPythonApplication rec {
> +  pname = "mu-repo";
> +  version = "1.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "fabioz";
> +    repo = pname;
> +    rev = with stdenv.lib;

```suggestion
    rev = with lib;
```
