From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq native_compute not working under NixOS
Date: Fri, 09 Feb 2018 23:53:46 +0000
Message-ID: <34657.c364602751@nixpkgs.nixlore.dev>
In-Reply-To: <34657@nixpkgs.nixlore.dev>
References: <34657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34657#issuecomment-364602751
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried patching the code to put the absolute path to the OCaml compiler but it just failed with:

```
sh: as : commande introuvable
File "/tmp/Coq_native17312b.native", line 1:
Error: Assembler error, input left in file /tmp/camlasm709f2d.s
```

so knowing where the OCaml tools are is not enough.

Moreover, the native compiler is not the only thing failing because it cannot find OCaml. The command `Extraction TestCompile` fails in the same way, although it may be less surprising to the user that it does.
