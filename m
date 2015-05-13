From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Ocaml enhancements
Date: Wed, 13 May 2015 17:51:02 +0000
Message-ID: <7823.c101758227@nixpkgs.nixlore.dev>
In-Reply-To: <7823@nixpkgs.nixlore.dev>
References: <7823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7823#issuecomment-101758227
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. I’m going to give a look to these commits.

About making ocaml-4.02 the default, I think we need to fix the camlp4 issue first. See http://caml.inria.fr/mantis/view.php?id=6605 for details. In particular, `mldonkey`, `ulex` and `optcomp` are broken.

Why do you use `dontStrip = true` everywhere? (I’m not saying it’s an error; I’d just like to understand).

`ctypes` does not build on my system (chrooted fedora linux_x64). It fails at finding `libffi`. Might be an upstream issue with their `configure` script. Quick and dirty workaround to be performed after `make libffi.config`:

```
    substituteInPlace libffi.config \
      --replace 'libffi_available=false' 'libffi_available=true'
```

`cohttp` fails to write in `/usr`; can be fixed adding `buildFlags = "PREFIX=$(out)";` to the derivation.
