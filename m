From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: check specialisation existence on the target host
Date: Thu, 31 Dec 2026 12:28:21 +0000
Message-ID: <609554.rc5109117385@nixpkgs.nixlore.dev>
In-Reply-To: <609554.patch.19f81bc3ce38@nixpkgs.nixlore.dev>
References: <609554@nixpkgs.nixlore.dev> <609554.patch.19f81bc3ce38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609554#discussion_r5109117385
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231122821.cQRJrSL_zfmPc61JHIcIZBNT59-aduAv1ZUWLEH-Pyw@z>

> diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_nix.py
> @@ -849,12 +850,15 @@ def test_set_profile(mock_run: Mock) -> None:
> [...]
>  ) -> None:
>      profile_path = Path("/path/to/profile")
> -    config_path = Path("/path/to/config")
> +    config_path = tmpdir / "config"
> +    specialisation_path = config_path / "specialisation/special"
>      mock_run.return_value = CompletedProcess([], 1)
>  
> +    os.makedirs(specialisation_path)

Use `specialisation_path.mkdir()` instead.
