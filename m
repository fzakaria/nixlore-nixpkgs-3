From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bring Darwin frameworks and libs into scope in all packages by default
Date: Mon, 30 Oct 2017 07:19:42 +0000
Message-ID: <10653.c340362073@nixpkgs.nixlore.dev>
In-Reply-To: <10653@nixpkgs.nixlore.dev>
References: <10653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10653#issuecomment-340362073
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley No it's opt-in, currently most expressions explicitly pass the darwin dependencies they need. With `darwin.callPackage` those packages will be in the default scope, but it has the caveat that it might shadow toplevel packages.

```nix
{
  libusb1 = callPackage ../development/libraries/libusb1 {
    inherit (darwin) libobjc;
    inherit (darwin.apple_sdk.frameworks) IOKit;
  };

  libusb1 = darwin.callPackage ../development/libraries/libusb1 {};
}
```
