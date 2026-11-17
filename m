From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth: 2.57.0 -> 2.63.7
Date: Tue, 17 Nov 2026 18:37:01 +0000
Message-ID: <584613.rc4604070985@nixpkgs.nixlore.dev>
In-Reply-To: <584613.rc4589675619@nixpkgs.nixlore.dev>
References: <584613@nixpkgs.nixlore.dev> <584613.rc4589675619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584613#discussion_r4604070985
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117183701.gwXFRfev8RAYnhJGnypaGhVvNsGu-PfyxlD4W7BmLIM@z>

> diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
> @@ -87,9 +87,6 @@ buildPythonPackage rec {
>  
>    disabledTestPaths = [
>      "system_tests/"
> -
> -    # cryptography 44 compat issue
> -    "tests/transport/test__mtls_helper.py::TestDecryptPrivateKey::test_success"

The test was disabled [here](https://github.com/NixOS/nixpkgs/pull/363255) and merged without any description except for this comment. I checked the version of `python3Packages.cryptography` which is now at 50. 

So I tried re-enabling this test and sure enough it passes.
