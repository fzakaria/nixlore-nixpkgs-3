From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] flexget: 1.2.337 -> 2.8.17
Date: Wed, 04 Jan 2017 08:51:25 +0000
Message-ID: <21636.rc94546442@nixpkgs.nixlore.dev>
In-Reply-To: <21636.rc94541730@nixpkgs.nixlore.dev>
References: <21636@nixpkgs.nixlore.dev> <21636.rc94541730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636#discussion_r94546442
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -9,23 +9,30 @@
> [...]
> +    sha256 = "e707bcbdf6d17244bc104753274f33044a4140a8aaac91016cf4a2f9d1f4e5bf";
>    };
>  
> +  # Unclear what it wants, but doesn't work.
>    doCheck = false;
> +  checkPhase = ''
> +    py.test
> +  '';

api_tests is the problematic directory:
```
flexget/tests/api_tests/test_server_api.py:13: in <module>
    from flexget.tests.conftest import MockManager
E   ImportError: No module named tests.conftest
```
Which in turn appears to make all of the tests in that directory fail with `fixture 'api_client' not found`.
