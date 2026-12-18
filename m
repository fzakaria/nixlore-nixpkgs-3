From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.6
Date: Fri, 18 Dec 2026 15:31:49 +0000
Message-ID: <603606.rc4979497745@nixpkgs.nixlore.dev>
In-Reply-To: <603606.patch.37d7709b6ed3@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.patch.37d7709b6ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4979497745
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218153149.bxf8EBIL-YIh_BAN9ZLT_on50jI3S67KJEIDQ_UPItY@z>

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -1,227 +1,360 @@
> [...]
> +    CARGO_PROFILE_RELEASE_LTO = "thin";
> +    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
> +    ZIG = lib.getExe zig_0_17;
> +  };
> +
> +  postPatch = ''
> +    patchShebangs apps/desktop/scripts scripts
> +    # nixpkgs' importCargoLock only vendors [[package]] entries, omitting [[patch.unused]].

we don't use `importCargoLock` so does this still hold up or is this just dead code copied over?
