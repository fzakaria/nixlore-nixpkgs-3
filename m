From: "bryaan" <bryaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specify Version of Package in Build Inputs
Date: Sun, 04 Mar 2018 00:01:58 +0000
Message-ID: <36266.c370189843@nixpkgs.nixlore.dev>
In-Reply-To: <36266@nixpkgs.nixlore.dev>
References: <36266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36266#issuecomment-370189843
X-GitHub-Login: bryaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c As per [docs](https://nixos.org/nixpkgs/manual/#sec-pkg-overrideDerivation) use of overrideDerivation is discouraged.

Say I use the recommended approach:

```
sqlite = pkgs.sqlite.overrideAttrs (oldAttrs: rec {
  name = "sqlite-3.21.0";
  src = fetchurl {
    url = "http://sqlite.org/2017/sqlite-autoconf-3210000.tar.gz";
    sha256 = "1qxvzdjwzw6k0kqjfabj86rnq87xdbwbca7laxxdhnh0fmkm3pfp";
  };
});
```

But hold on, there are build steps, compile options, and more that will come from the base sqlite derivation file that may not be the same across versions of the package.  How do I reconcile that?

So the only option I see is copying the sqlite derivation in its entirety.  Is this correct?
