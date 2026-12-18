From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.4
Date: Fri, 18 Dec 2026 15:31:49 +0000
Message-ID: <603606.rc4979497745@nixpkgs.nixlore.dev>
In-Reply-To: <603606.patch.89d2e88abaee@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.patch.89d2e88abaee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4979497745
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218153149.H45nklQyv8YFNgchEvr3CNHz7P07R9EGFVGuXCeU-YI@z>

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
