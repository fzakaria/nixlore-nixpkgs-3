From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dune: 1.9.2 -> 1.10.0
Date: Tue, 04 Jun 2019 12:25:57 +0000
Message-ID: <62256.c498649518@nixpkgs.nixlore.dev>
In-Reply-To: <62256@nixpkgs.nixlore.dev>
References: <62256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62256#issuecomment-498649518
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is the following:

```
  Multiple rules generated for _build/default/Camomile/installConfig.ml:
  - file present in source tree
  - Camomile/jbuild:4
  Hint: rm -f Camomile/installConfig.ml
```

Removing this line of the camomile:

```
	configurePhase = "ocaml configure.ml --share $out/share/camomile";
```

will fix the build of camomile but then it is gettext that fails with

```
  Fatal error: exception Not_found
```
