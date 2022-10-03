From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidance for packaging packages providing Python bindings
Date: Mon, 03 Oct 2022 11:31:38 +0000
Message-ID: <40835.c1265306633@nixpkgs.nixlore.dev>
In-Reply-To: <40835@nixpkgs.nixlore.dev>
References: <40835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40835#issuecomment-1265306633
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A common pattern these days is to put, when possible, the bindings in a separate output, `.python`. This works often fine, but not always. Specifically, it will not work when the bindings need to be found by `pip` (that is when the package is a build input in a  `buildPython*`, and the package also has a `.dev` output. When a `.dev` is created, `propagated-build-inputs` file goes in there. We explicitly select `.python` and thus other outputs don't get added. We could potentially set `propagatedBuildOutputs`.

Probably a better method is to use multiple derivations. Either make an entire rebuild or, when possible, output a wheel in say a `dist` output, and then have a second derivation that uses `buildPython*` to install the wheel.

https://github.com/NixOS/nixpkgs/pull/193188#issuecomment-1265264255
