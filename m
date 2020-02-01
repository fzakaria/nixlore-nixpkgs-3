From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Sat, 01 Feb 2020 02:28:56 +0000
Message-ID: <71684.c580981606@nixpkgs.nixlore.dev>
In-Reply-To: <71684@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#issuecomment-580981606
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's a bit late, but just wanted to throw in my two cents on this (since I'm buried in other things lately :-/): I do like the switch, since I'm already using Python in a lot of my tests, particularly the WebDriver/Selenium ones, but I find the 4 space indentation and line length enforcement pretty awkward.

Maybe I'm not up-to-date on this (last checked was when writing the [`nginx-etag` test](https://github.com/NixOS/nixpkgs/blob/7ec40ece4ac19a6ae2bef2544636f1069c63a6fa/nixos/tests/nginx-etag.nix)) and it's no longer the case, but while I would prefer PEP-8 style indenting for *standalone* Python files, it's not only very weird to look at when used inline - given that Nix expressions commonly use 2 spaces for indentation - but also makes it annoying to tab twice in the editor for every block.

Same goes for the line length, I'm *theoretically* fine with the limit and I do enforce 79 chars myself when writing Nix code, but this falls short if you have things like this:

```nix
{ testScript = ''
    machine.succeed("ls ${someStorePath}")
  '';
}
```

Since `black` only knows about the *resulting* script, this would result in an error and you need to write it like this:

```nix
{ testScript = ''
    machine.succeed(
      "ls ${someStorePath}"
    )
  '';
}
```

... even though the line length is fine on the Nix side. Worse off, if you have a line where the derivation name is just long enough so `black` would break it, a simple version change of a derivation could break the validation of the test script, eg. if you have `somedrv-1.0.99` versus `somedrv-1.1.0`.
