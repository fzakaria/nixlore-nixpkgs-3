From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing versions of libraries shipped with GHC is hard
Date: Mon, 24 Nov 2014 07:48:33 +0000
Message-ID: <5099.c64159613@nixpkgs.nixlore.dev>
In-Reply-To: <5099@nixpkgs.nixlore.dev>
References: <5099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5099#issuecomment-64159613
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's impossible to replace GHC core libraries via Nix unless we patch and re-build GHC. GHC itself depends on those libraries, i.e. it's own core libraries refer to each other. Note the error message you quoted:

```
package ghc-7.8.3 requires transformers-0.3.0.0
```

There is nothing we can do about that.
