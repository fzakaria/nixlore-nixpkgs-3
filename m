From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grsecurity does not work in virtualbox
Date: Tue, 14 Jun 2016 01:59:20 +0000
Message-ID: <6905.c225760016@nixpkgs.nixlore.dev>
In-Reply-To: <6905@nixpkgs.nixlore.dev>
References: <6905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6905#issuecomment-225760016
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Virtualbox is officially unsupported currently, so this is not expected to work. To use virtualbox, override the stock NixOS grsec kernel with a suitable kernel config, as in

``` nix
linux_grsec_nixos.override {
  extraConfig = ''
    # ...
  '';
}
```
