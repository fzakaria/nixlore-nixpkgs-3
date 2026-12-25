From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: handle units loaded from outside /etc
Date: Fri, 25 Dec 2026 20:21:39 +0000
Message-ID: <595537.rc5056965868@nixpkgs.nixlore.dev>
In-Reply-To: <595537.patch.dda3fb66e267@nixpkgs.nixlore.dev>
References: <595537@nixpkgs.nixlore.dev> <595537.patch.dda3fb66e267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595537#discussion_r5056965868
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225202139.UF1IXrMc5HaH4SfR2N4cJDtw4P8oVHN_ymRff2fz1TY@z>

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -1129,23 +1129,57 @@ fn unit_file_state(unit_file: impl AsRef<Path>) -> Result<UnitFileState> {
> [...]
> +        toplevel.join("etc").join(rest)
> +    } else {
> +        path.to_path_buf()
> +    }
> +}
> +
> +/// Whether systemd loaded the unit from its file in the scope's unit directory
> +/// of `toplevel`. Usually the FragmentPath is in that directory. But when the

There's something wrong with the grammar here, this is missing a verb?
