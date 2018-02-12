From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catfish: 1.4.2 -> 1.4.4
Date: Mon, 12 Feb 2018 19:39:43 +0000
Message-ID: <34899.rc167664186@nixpkgs.nixlore.dev>
In-Reply-To: <34899.rc167636800@nixpkgs.nixlore.dev>
References: <34899@nixpkgs.nixlore.dev> <34899.rc167636800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34899#discussion_r167664186
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/catfish/default.nix b/pkgs/applications/search/catfish/default.nix
> @@ -45,6 +45,9 @@ pythonPackages.buildPythonApplication rec {
>      done
>    '';
>  
> +  # Disable tests, they don't exist and break the builds (according to debian)
> +  doCheck = false;

Testing gives the following errors:
```
running install tests
ERROR: Python module helpers not found
ERROR: Python module Window not found
ERROR: Python module catfishconfig not found
ERROR: Python module catfishconfig not found
ERROR: Python module Builder not found
ERROR: Python module helpers not found
ERROR: Python module catfishconfig not found
ERROR: Python module zeitgeist.client not found
ERROR: Python module zeitgeist.datamodel not found
ERROR: Python module zeitgeist not found
ERROR: Python module helpers not found
```

Those modules are installed at `$out/lib/python2.7/site-packages/catfish_lib/`.
