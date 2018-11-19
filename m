From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rstudio qt error
Date: Mon, 19 Nov 2018 08:41:28 +0000
Message-ID: <48826.c439812760@nixpkgs.nixlore.dev>
In-Reply-To: <48826@nixpkgs.nixlore.dev>
References: <48826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48826#issuecomment-439812760
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry it took me a while.

I patched it locally, but still get the same error.

Just to make sure I did it correctly, the point was to get the rstudio script to look like this (specifically, the `QT_PLUGIN_PATH` variable), right?
```
#! /nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash -e
export R_PROFILE_USER='/nix/store/zmda1qdpg0gnlvj8rskaxd19zj283ikl-RStudio-1.1.456-wrapper/fix_libs.R'
export QT_PLUGIN_PATH='/nix/store/v1g34bsiwv0qi0q80pawjx3qvimlbhdg-qtbase-5.11.1-bin/lib/5.11/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
exec "/nix/store/4x2vjn0q8xqyridcznvv2vzzax817p5m-RStudio-1.1.456/bin/rstudio"  "${extraFlagsArray[@]}" "$@"
/nix/store/zmda1qdpg0gnlvj8rskaxd19zj283ikl-RStudio-1.1.456-wrapper/bin/rstudio
```

Anyway, the problem seems to be that the directory
```
/nix/store/v1g34bsiwv0qi0q80pawjx3qvimlbhdg-qtbase-5.11.1-bin/lib/5.11/plugins
```
does not exist. It should be
```
/nix/store/v1g34bsiwv0qi0q80pawjx3qvimlbhdg-qtbase-5.11.1-bin/lib/qt-5.11/plugins
```
(there's a **qt-** too much or too little).
But I have no clue how to fix that :)
