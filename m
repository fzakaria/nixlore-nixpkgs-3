From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: refactor needless quoting of homepage meta attribute
Date: Mon, 31 Jul 2017 20:09:10 +0000
Message-ID: <27809.c319181757@nixpkgs.nixlore.dev>
In-Reply-To: <27809@nixpkgs.nixlore.dev>
References: <27809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27809#issuecomment-319181757
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this command to track down some links that shouldn't have been unquoted:
```
rg 'homepage = [a-z]+:.*;' --no-filename -o | while read e; do echo $e; nix-instantiate --eval -E "let $e in homepage"; done 2>&1 | rg 'error: ' -B 1
```

and fixed them.
