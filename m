From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wfuzz: init at 2.4.2
Date: Thu, 19 Dec 2019 23:12:51 +0000
Message-ID: <76058.rc360163867@nixpkgs.nixlore.dev>
In-Reply-To: <76058.patch.b20fb659c248@nixpkgs.nixlore.dev>
References: <76058@nixpkgs.nixlore.dev> <76058.patch.b20fb659c248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76058#discussion_r360163867
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  checkInputs = [ netaddr ];
> +
> +  # Skip tests requiring a local web server.
> +  checkPhase = ''
> +    export HOME=$(mktemp -d)
> +    runnable_tests="$(ls tests/test_* | grep -vE 'acceptance')"
> +    ${python.interpreter} -m unittest $runnable_tests

you could also do:
``` 
 checkInputs = [ pytest netaddr ];
  checkPhase = ''
    HOME=$TMPDIR pytest \
      tests/test_{moduleman,filterintro,reqresp,api,clparser,dotdict}.py
  '';
```
