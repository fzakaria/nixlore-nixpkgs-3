From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust rls 1.41 does not build on Darwin
Date: Mon, 24 Feb 2020 18:18:33 +0000
Message-ID: <80915.c590475192@nixpkgs.nixlore.dev>
In-Reply-To: <80915@nixpkgs.nixlore.dev>
References: <80915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80915#issuecomment-590475192
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My mistake, it was only working because of a local change I'd made that effectively boils down to:

```
    overlays = [
      (self: super: {
         rustPackages_1_41_0 = super.rustPackages_1_41_0 // {
           rls = super.rustPackages_1_41_0.rls.overrideAttrs(attrs: {
               buildInputs = attrs.buildInputs ++ [ self.llvm_9 ];
             });
         };
         rustPackages = self.rustPackages_1_41_0;
         rls = self.rustPackages_1_41_0.rls;
       })
    ];
```
