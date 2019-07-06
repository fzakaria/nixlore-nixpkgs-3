From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restoring OpenCL support in Mesa
Date: Sat, 06 Jul 2019 14:55:22 +0000
Message-ID: <62933.c508932182@nixpkgs.nixlore.dev>
In-Reply-To: <62933@nixpkgs.nixlore.dev>
References: <62933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62933#issuecomment-508932182
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With OpenCL support:

```
$ nix path-info -S /nix/store/am103lnxa5h15z7xj0ziy5m26rnwnfr1-mesa-18.3.4-drivers/
/nix/store/am103lnxa5h15z7xj0ziy5m26rnwnfr1-mesa-18.3.4-drivers  1177379384
```

Without (I think; the noglu/txc stuff is a bit confusing to me):

```
$ nix path-info -S /nix/store/073km24qkqr808q7zvz785smzp6ck592-mesa-noglu-18.3.4-drivers
/nix/store/073km24qkqr808q7zvz785smzp6ck592-mesa-noglu-18.3.4-drivers     210949288
```

So that's a five-factor increase!  Not surprising given that it probably includes all of LLVM.
