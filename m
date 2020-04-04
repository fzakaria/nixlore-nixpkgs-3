From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadical: init at 1.2.1
Date: Sat, 04 Apr 2020 11:29:54 +0000
Message-ID: <83224.rc403459444@nixpkgs.nixlore.dev>
In-Reply-To: <83224.patch.c5a12e33d29e@nixpkgs.nixlore.dev>
References: <83224@nixpkgs.nixlore.dev> <83224.patch.c5a12e33d29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83224#discussion_r403459444
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cadical/default.nix b/pkgs/applications/science/logic/cadical/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "cadical";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "arminbiere";
> +    repo = pname;

```suggestion
    repo = "cadical";
```

`repo` and `pname` are the same, but they don't necessarily change together.
