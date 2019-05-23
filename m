From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passthru.updateScript is a little hard to use
Date: Thu, 23 May 2019 17:52:55 +0000
Message-ID: <61935.c495320167@nixpkgs.nixlore.dev>
In-Reply-To: <61935@nixpkgs.nixlore.dev>
References: <61935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61935#issuecomment-495320167
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It occurred to me this morning that if I set the `updateScript` to a string, it won't be moved into the nix store. Experimentally, the following seems to work:

```nix
passthru.updateScript = toString ./update.sh;
```

Of course, the script itself still needs to handle the `$PWD` being some arbitrary location, but at least it can then use `"$(dirname "${BASH_SOURCE[0]}")"` to find its containing folder.

In any case, this is non-obvious. It might be worth updating the manual to mention the behavioral distinction between providing a path and providing a string.
