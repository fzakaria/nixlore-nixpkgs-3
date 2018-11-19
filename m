From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 17:44:01 +0000
Message-ID: <50527.c439980485@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439980485
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a side note, it would be nice to have support for wrapping tests in the setup hooks so that we do not need to do
> 
> [nixpkgs/pkgs/development/libraries/libdazzle/default.nix](https://github.com/NixOS/nixpkgs/blob/0925c482c8378e8a6a8724edc6596ea60f90a113/pkgs/development/libraries/libdazzle/default.nix#L28-L33)
> Lines 28 to 33 in [0925c48](/NixOS/nixpkgs/commit/0925c482c8378e8a6a8724edc6596ea60f90a113)
>    checkPhase = '' 
>      export NO_AT_BRIDGE=1 
>      xvfb-run -s '-screen 0 800x600x24' dbus-run-session \ 
>        --config-file=${dbus.daemon}/share/dbus-1/session.conf \ 
>        meson test --print-errorlogs 
>    '';

Yes! This would be nice to abstract out. It would also be useful with my "exeWrapper" work:

#50212 

So, you could run tests after cross compiling. It gets a little bit complicated because you may not have all of the right tools cross built in this case, but it's a similar principle to dbus-run-session.
