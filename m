From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: expose man pages of temporarily installed (nix-shell) packages
Date: Thu, 20 Jun 2024 17:45:44 +0000
Message-ID: <21946.c2181219510@nixpkgs.nixlore.dev>
In-Reply-To: <21946@nixpkgs.nixlore.dev>
References: <21946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21946#issuecomment-2181219510
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now this can be done manually. For example for enabling `openssl` man pages:

```nix
with import(builtins.fetchTarball{
  name = "2024-05-31";
  url = "https://github.com/NixOS/nixpkgs/archive/refs/tags/24.05.tar.gz";
  sha256 = "sha256:1lr1h35prqkd1mkmzriwlpvxcb34kmhc9dnr48gkm8hh089hifmx";
}){};
mkShell {
  shellHook = ''
    export MANPATH=${openssl.man}/share/man:$MANPATH
  '';
}
```

Then doing `man SSL_new` works.
