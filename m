From: "neongreen" <neongreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: protobuf depends on C++ compiler
Date: Fri, 22 Nov 2019 16:17:52 +0000
Message-ID: <73919.c557595929@nixpkgs.nixlore.dev>
In-Reply-To: <73919@nixpkgs.nixlore.dev>
References: <73919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73919#issuecomment-557595929
X-GitHub-Login: neongreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My solution:

```bash
# https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/protobuf/generic-v3.nix

  postConfigure = ''
    sed -i -e 's/ -g / /g' Makefile src/Makefile gmock/make/Makefile googletest/make/Makefile
  '';
```

Seems hacky.
