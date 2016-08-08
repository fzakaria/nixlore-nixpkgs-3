From: "dsferruzza" <dsferruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "TOS hash mismatch" when using acme / simp_le / letsencrypt
Date: Mon, 08 Aug 2016 16:41:49 +0000
Message-ID: <17455.c238295549@nixpkgs.nixlore.dev>
In-Reply-To: <17455@nixpkgs.nixlore.dev>
References: <17455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17455#issuecomment-238295549
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz any news?

If someone need a fix, just add the following snippet to your configuration to override the `simp_le` package with a patched one:

```
# Fix simp_le (see https://github.com/NixOS/nixpkgs/issues/17455)
nixpkgs.config.packageOverrides = pkgs: rec {
  simp_le = pkgs.simp_le.overrideDerivation (oldAttrs: {
    patches = [
    (pkgs.fetchpatch {
      url = "https://github.com/kuba/simp_le/commit/4bc788fdd611c4118c3f86b5f546779723aca5a7.patch";
      sha256 = "0036p11qn3plydv5s5z6i28r6ihy1ipjl0y8la0izpkiq273byfc";
    })
    ];
  });
};
```

Then you can use the `security.acme` options as usual!

But I hope the patch will soon be available in `16.03` :)
