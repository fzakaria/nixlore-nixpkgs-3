From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve memory consumption of overriding functions
Date: Mon, 31 Oct 2016 19:38:14 +0000
Message-ID: <19815.c257397578@nixpkgs.nixlore.dev>
In-Reply-To: <19815@nixpkgs.nixlore.dev>
References: <19815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19815#issuecomment-257397578
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa indeed, this is only for `override` and not `overridDerivation`.  I have other plans for `overrideDerivation` but these would be as heavy changes to nixpkgs.

@cstrahan This should not change this feature.  The idea is that instead of keeping the result of the `import path`, we would keep `path` instead.
