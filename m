From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `$out` Empty when stdenv `name` Includes Question Mark
Date: Fri, 18 Jan 2019 17:00:03 +0000
Message-ID: <54199.c455616104@nixpkgs.nixlore.dev>
In-Reply-To: <54199@nixpkgs.nixlore.dev>
References: <54199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54199#issuecomment-455616104
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bash interprets the ? as a wildcard. Because "/nix/store/...-a?c" doesn't match any files, the glob returns nothing.

You can quote "$out" to avoid this issue.

Alternatively you can uset nullglob with:

```
    shopt -u nullglob
```
