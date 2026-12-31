From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: check specialisation existence on the target host
Date: Thu, 31 Dec 2026 16:40:52 +0000
Message-ID: <609554.rc5110952301@nixpkgs.nixlore.dev>
In-Reply-To: <609554.rc5109117385@nixpkgs.nixlore.dev>
References: <609554@nixpkgs.nixlore.dev> <609554.rc5109117385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609554#discussion_r5110952301
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Apparently [the `tmpdir` fixture is deprecated](https://docs.pytest.org/en/stable/how-to/tmp_path.html#tmpdir-and-tmpdir-factory) (and returns a `LocalPath`, which doesn’t accept the `parents` parameter to `mkdir`), so I took the opportunity to replace its occurences with the new `tmp_path`.
