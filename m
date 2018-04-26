From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-2.7.14: Fix #27177 and #25750
Date: Thu, 26 Apr 2018 14:43:59 +0000
Message-ID: <39555.rc184415539@nixpkgs.nixlore.dev>
In-Reply-To: <39555.rc184412447@nixpkgs.nixlore.dev>
References: <39555@nixpkgs.nixlore.dev> <39555.rc184412447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39555#discussion_r184415539
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -60,6 +60,24 @@ let
> [...]
> +        name = "re_match_index.patch";
> +        url = "https://bugs.python.org/file43084/re_match_index.patch";
> +        sha256 = "0l9rw6r5r90iybdkp3hhl2pf0h0s1izc68h5d3ywrm92pq32wz57";
> +      })
> +
> +      # "`type_getattro()` calls `tp_descr_get(self, obj, type)` without actually owning a reference to "self".
> +      # In very rare cases, this can cause a segmentation fault if "self" is deleted by the descriptor."
> +      # https://github.com/python/cpython/pull/6118

Thats true, I also only applied this to 2.7 to minimize rebuilds. But since this is a crashing bug, here it might really be a good idea to add it to all versions. Especially since the other PR triggers rebuilds across all versions anyways -- but that only matters if this gets merged before those builds run (which is a bit optimistic).
