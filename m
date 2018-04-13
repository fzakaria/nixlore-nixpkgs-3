From: "luke-clifton" <luke-clifton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isDir in pkgs/top-level/impure.nix always succeeds if path exists
Date: Fri, 13 Apr 2018 10:10:27 +0000
Message-ID: <37332.c381090490@nixpkgs.nixlore.dev>
In-Reply-To: <37332@nixpkgs.nixlore.dev>
References: <37332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37332#issuecomment-381090490
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a real solution, but using strings instead of paths works.

```
nix-repl> "/test" + "/."
"/test/."

nix-repl> /test + "/."
/test
```
