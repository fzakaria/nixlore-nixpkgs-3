From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-compliance: init at v1.2.11
Date: Wed, 17 Jun 2020 17:14:49 +0000
Message-ID: <85322.rc441701791@nixpkgs.nixlore.dev>
In-Reply-To: <85322.r432609540@nixpkgs.nixlore.dev>
References: <85322@nixpkgs.nixlore.dev> <85322.r432609540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85322#discussion_r441701791
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/junit-xml/default.nix b/pkgs/development/python-modules/junit-xml/default.nix
> @@ -19,6 +19,16 @@ buildPythonPackage rec {
> [...]
> +  #          40 passed
> +  #           1 failed
> +  #             - test_junit_xml.py:255 TestSuiteTests.test_to_xml_string
> +  doCheck = false;
> +
>    checkPhase = ''
>      pytest
>    '';

```suggestion
   # some comment as to why a tests is being skipped
   checkPhase = ''
    pytest -k 'not to_xml_string'
  '';
```
