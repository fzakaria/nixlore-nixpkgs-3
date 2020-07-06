From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Mon, 06 Jul 2020 01:38:59 +0000
Message-ID: <22789.rc449946506@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r449946506
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nss/default.nix b/pkgs/development/python-modules/nss/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  checkPhase = ''
> +    export PYTHONPATH=$(echo $(pwd)/build/lib.*):$PYTHONPATH
> +    python test/run_tests
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Python binding for NSS";
> +    homepage    = https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/Python_binding_for_NSS;

```suggestion
    homepage    = "https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/Python_binding_for_NSS";
```
