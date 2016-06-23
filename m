From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mono44: Init at 4.4.1.0
Date: Thu, 23 Jun 2016 21:19:24 +0000
Message-ID: <16462.c228187146@nixpkgs.nixlore.dev>
In-Reply-To: <16462@nixpkgs.nixlore.dev>
References: <16462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16462#issuecomment-228187146
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that including this PR in its current state would break the build for the following packages:

```
pdfmod-0.9.1
Newtonsoft.Json-6.0.8
EventStore-3.5.0
Paket-1.18.2
FSharp.AutoComplete-0.18.2
hyena-0.5
mono-zeroconf-0.9.0
nant-2015-11-15
gdata-sharp-2.2.0.0
ExtCore-0.8.46
FSharp.Compiler.Service-0.0.90
openra-20160508
fstar-0.9.2.0
Deedle-1.2.0
monodevelop-5.9.4.5
```

(List obtained with `nox-review wip ...` and `nix-build --keep-going ...` with and without this PR.)
