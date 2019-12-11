From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snippetpixie: init at 1.2.2
Date: Wed, 11 Dec 2019 23:05:22 +0000
Message-ID: <75472.c564773201@nixpkgs.nixlore.dev>
In-Reply-To: <75472@nixpkgs.nixlore.dev>
References: <75472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75472#issuecomment-564773201
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ianmjones You can run it like
```
nix-build -A snippetpixie
./result/bin/$binary
$binary
```

and I think it should be reproduced in nix-shell too
```
nix-build -A snippetpixie
nix-shell -p ./result
$binary
```

Oh, I didn't emphasize enough that it's run uninstalled. That's why I mentioned that application is wrapped to have the nix store path with its XDG_DATA_DIR.

Edit: Completely forgot I've disabled at-spi in Pantheon due to defunct bugs. Ignore that warning.
