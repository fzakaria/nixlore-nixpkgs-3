From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] http2tcp: init at 0.5
Date: Wed, 11 Mar 2020 17:24:32 +0000
Message-ID: <81895.rc391137954@nixpkgs.nixlore.dev>
In-Reply-To: <81895.patch.c550043dc695@nixpkgs.nixlore.dev>
References: <81895@nixpkgs.nixlore.dev> <81895.patch.c550043dc695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81895#discussion_r391137954
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/http2tcp/default.nix b/pkgs/tools/networking/http2tcp/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, python3Packages
> +, fetchurl
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +
> +  pname = "http2tcp";
> +  version = "0.5";

i would move format up here
```suggestion
  version = "0.5";
  format = "other";
```
