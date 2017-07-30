From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptop: init at 0.1.0
Date: Sun, 30 Jul 2017 20:50:01 +0000
Message-ID: <27778.c318928546@nixpkgs.nixlore.dev>
In-Reply-To: <27778@nixpkgs.nixlore.dev>
References: <27778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27778#issuecomment-318928546
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know how I could test this with `nix-shell`?  These seem to work:
```
$ nix-build -A cryptop
/nix/store/pr3xcl3dy6nzrnw92m4h2yfbv5j041r1-cryptop-0.1.0
$ nix-repl '<src>' 
> :b cryptop
  out -> /nix/store/pr3xcl3dy6nzrnw92m4h2yfbv5j041r1-cryptop-0.1.0
```
but this one complains about undefined cryptop string:
```
$ nix-shell --pure '<src>' -p "cryptop"
error: undefined variable 'cryptop' at (string):1:74
```
Any hints?
