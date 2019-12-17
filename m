From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Tue, 17 Dec 2019 12:26:32 +0000
Message-ID: <72828.c566520427@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-566520427
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to "forward" attributes as variables in Python, like it is done in derivations? Would it be a good idea? IMHO you would get the best of both worlds ^^

From the top of my head, this should be possible:
```nix

testScript = ''
   PYTHON_VAR=${nix_interpolation}

  ${lib.readFile ./testScript.py}
'';
```
and then use `PYTHON_VAR` in your `testScript.py` as if it were defined there.
