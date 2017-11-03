From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio fails to upload
Date: Fri, 03 Nov 2017 11:34:16 +0000
Message-ID: <31136.c341680064@nixpkgs.nixlore.dev>
In-Reply-To: <31136@nixpkgs.nixlore.dev>
References: <31136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31136#issuecomment-341680064
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not work. An interesting side node: `platformio` itself downloads the avrdude binary to `$HOME/.platformio/packages/tool-avrdude/avrdude_bin`. The file `$HOME/.platformio/packages/tool-avrdude/avrdude` is only a wrapper script to redirect input and ouput: 
```
#!/bin/bash

export LD_LIBRARY_PATH="`dirname "$0"`"
exec -a "$0" "`dirname "$0"`/avrdude_bin" "$@"
```
So an easy workaround is to install `avrdude` itself and replace 
```
exec -a "$0" "`dirname "$0"`/avrdude_bin" "$@"
``` 
with 
```exec -a "$0" "`which avrdude`" "$@"```
Can this be fixed in nix? Or is it somewhat unrealistic to provide the needed library for this prebuilt binary of avrdude?
