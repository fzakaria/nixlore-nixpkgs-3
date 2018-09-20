From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plan9 bin paths seem incorrectly configured
Date: Thu, 20 Sep 2018 20:15:43 +0000
Message-ID: <46889.c423318100@nixpkgs.nixlore.dev>
In-Reply-To: <46889@nixpkgs.nixlore.dev>
References: <46889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46889#issuecomment-423318100
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried to fix the issue yet; can anyone confirm if the reason is that it just has too many utilities that conflict with standard linux utilities? Anyway, for now, I'm using it with nix-shell:
```nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "plan9Env";
  buildInputs = [
    plan9port
  ];
  src = null;
  shellHook = ''
    export PATH=$PATH:${plan9port}/plan9/bin
    _acme () {
      \acme  -f ${plan9port}/plan9/font/luc/unicode.7.font "$@"
    }
    alias acme=_acme
  '';
}

```
