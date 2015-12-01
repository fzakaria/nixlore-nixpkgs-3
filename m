From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow nixos-rebuild without NIX_REMOTE=daemon
Date: Tue, 01 Dec 2015 12:13:03 +0000
Message-ID: <11384.c160950060@nixpkgs.nixlore.dev>
In-Reply-To: <11384@nixpkgs.nixlore.dev>
References: <11384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11384#issuecomment-160950060
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible to check for an unset var in bash like this:

``` bash
if [ ! -v NIX_REMOTE ]; then
  export NIX_REMOTE="nix-daemon"
fi
```

This will allow an empty NIX_REMOTE. Requires bash 4.2, which we happily have hardcoded in the `nixos-rebuild` shebang.
