From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgedit: init at 0.10.0
Date: Mon, 11 Jan 2021 18:24:56 +0000
Message-ID: <83597.rc555251489@nixpkgs.nixlore.dev>
In-Reply-To: <83597.patch.edd795ce6f0c@nixpkgs.nixlore.dev>
References: <83597@nixpkgs.nixlore.dev> <83597.patch.edd795ce6f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83597#discussion_r555251489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dgedit/default.nix b/pkgs/applications/audio/dgedit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "11mcfa6h61q0gk0ynfpqql4lnih0m3y2z9mdjq4p1219hrapxs5q";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ pkg-config autoreconfHook wrapQtAppsHook ];
> +  buildInputs = [ qtbase qtx11extras qttools libao libsndfile ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
