From: "Amar1729" <Amar1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ack` installs, but reports "use: command not found"
Date: Tue, 15 Jan 2019 22:44:38 +0000
Message-ID: <47302.c454580881@nixpkgs.nixlore.dev>
In-Reply-To: <47302@nixpkgs.nixlore.dev>
References: <47302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47302#issuecomment-454580881
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This [stackoverflow solution](https://stackoverflow.com/a/10826085/5749775) is an interesting workaround - could maybe considered as wrapper logic for `buildPerlModule` on darwin
```
#!/bin/bash
script="$1" 
shebang=$(head -1 "$script")
interp=( ${shebang#\#!} )        # use an array in case a argument is there too
# now run it
exec "${interp[@]}" "$script"
```
