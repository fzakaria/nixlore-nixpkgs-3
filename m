From: "pftbest" <pftbest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxPython build fails on staging
Date: Wed, 08 May 2019 13:19:02 +0000
Message-ID: <54865.c490482277@nixpkgs.nixlore.dev>
In-Reply-To: <54865@nixpkgs.nixlore.dev>
References: <54865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54865#issuecomment-490482277
X-GitHub-Login: pftbest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to compile wxPython on macos with this overlay
```nix
self: super: {
  python27 = super.python27.override {
    packageOverrides = pself: psuper: {
      wxPython = psuper.wxPython.overrideAttrs (old: {

        buildInputs = old.buildInputs ++ [
          self.pkgs.darwin.apple_sdk.frameworks.Carbon
          self.pkgs.darwin.apple_sdk.frameworks.Cocoa
        ];

      });
    };
  };
}
```
