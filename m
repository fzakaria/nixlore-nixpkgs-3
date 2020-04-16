From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stig: use pytestCheckHook framework
Date: Thu, 16 Apr 2020 16:09:32 +0000
Message-ID: <85364.rc409677385@nixpkgs.nixlore.dev>
In-Reply-To: <85364.patch.f384a0e173c7@nixpkgs.nixlore.dev>
References: <85364@nixpkgs.nixlore.dev> <85364.patch.f384a0e173c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85364#discussion_r409677385
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
> @@ -38,17 +38,22 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +
> +  preCheck = ''
> +    export LC_ALL=C
>    '';
>  
> +  pytestFlagsArray = [
> +    "tests"
> +    "--deselect=tests/client_test/ttypes_test.py::TestTimestamp::test_string__month_day_hour_minute_second"

The comment that was there from before.

```suggestion
    # test_string__month_day_hour_minute_second fails on darwin
    "--deselect=tests/client_test/ttypes_test.py::TestTimestamp::test_string__month_day_hour_minute_second"
```
