From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation without an "out" output not possible
Date: Mon, 13 Jun 2016 08:32:55 +0000
Message-ID: <16182.c225519192@nixpkgs.nixlore.dev>
In-Reply-To: <16182@nixpkgs.nixlore.dev>
References: <16182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16182#issuecomment-225519192
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`foo` is correct but you apparently need to override multiple of them. In the linked docs there's a list with defaults, e.g. for `outputBin` the defaults are `bin` or `out`... so if you have neither you have to be explicit.

For a general fix, we should improve the error message. And/or we might work out some other changes to support `out`-less derivations better; I didn't think those would be common &ndash; note that e.g. `--prefix` is always set to `$out` (even if that's expanded to empty string) and similar things that go against...
