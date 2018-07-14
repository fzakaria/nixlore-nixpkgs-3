From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: add nixos module
Date: Sat, 14 Jul 2018 06:36:14 +0000
Message-ID: <43511.c405003137@nixpkgs.nixlore.dev>
In-Reply-To: <43511@nixpkgs.nixlore.dev>
References: <43511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43511#issuecomment-405003137
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would also be useful with a configuration option to wrap programs in `$PATH` with firejail.

I'm thinking something like:
```nix
programs.firejail = {
  enable = true;
  wrapBins = {
    mpv = "${mpv}/bin/mpv";
  };
};
```

That would be a really easy way for NixOS users to get MAC-ish behaviour for certain software.
