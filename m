From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: init at 1.1.4
Date: Thu, 04 Oct 2018 04:24:20 +0000
Message-ID: <47694.rc222534306@nixpkgs.nixlore.dev>
In-Reply-To: <47694.rc222166473@nixpkgs.nixlore.dev>
References: <47694@nixpkgs.nixlore.dev> <47694.rc222166473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47694#discussion_r222534306
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +  patchPhase = ''
> +    substituteInPlace Makefile --replace "/usr/lib" "$out/lib"
> +    substituteInPlace ./include/container/jack/main.h --replace "/usr/lib" "$out/lib"
> +    substituteInPlace ./include/container/vst/main.h --replace "/usr/lib" "$out/lib"
> +  '';
> +
> +  buildPhase = "make all && make release";
> +

You can override ```checkPhase``` if there isn't a way to invoke it via ```make```. From a cursory glance at the link you mentioned, based on this:

> If we don's specify any unit test name in argument, then all available unit tests will be launched.

You should be able to do something like this to run the unit tests:
```
checkPhase = ''
  runHook preCheck
  .build/lsp-plugins-test utest
  runHook postCheck
'';
```
