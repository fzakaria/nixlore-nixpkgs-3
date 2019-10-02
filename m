From: "luke-clifton" <luke-clifton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: fix barbly
Date: Wed, 02 Oct 2019 06:12:09 +0000
Message-ID: <70222.c537351740@nixpkgs.nixlore.dev>
In-Reply-To: <70222@nixpkgs.nixlore.dev>
References: <70222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70222#issuecomment-537351740
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I did test it, simple overlay and manually applying what I think the result of this PR will do.

```
self: super:
{
    barbly = self.haskell.lib.addBuildDepend (self.haskellPackages.callHackage "barbly" "0.1.0.0" {}) self.darwin.apple_sdk.frameworks.AppKit;
}
```
