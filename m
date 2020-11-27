From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgedit: init at 0.10.0
Date: Fri, 27 Nov 2020 21:54:10 +0000
Message-ID: <83597.rc531793947@nixpkgs.nixlore.dev>
In-Reply-To: <83597.patch.edd795ce6f0c@nixpkgs.nixlore.dev>
References: <83597@nixpkgs.nixlore.dev> <83597.patch.edd795ce6f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83597#discussion_r531793947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dgedit/default.nix b/pkgs/applications/audio/dgedit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchgit {
> +    url = "git://git.drumgizmo.org/dgedit.git/";
> +    rev = "v${version}";
> +    sha256 = "11mcfa6h61q0gk0ynfpqql4lnih0m3y2z9mdjq4p1219hrapxs5q";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig autoreconfHook wrapQtAppsHook ];

```suggestion
  nativeBuildInputs = [ pkg-config autoreconfHook wrapQtAppsHook ];
```
