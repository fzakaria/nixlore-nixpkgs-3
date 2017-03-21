From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix GTK dependencies in wrappers
Date: Tue, 21 Mar 2017 18:35:36 +0000
Message-ID: <24133.c288177028@nixpkgs.nixlore.dev>
In-Reply-To: <24133@nixpkgs.nixlore.dev>
References: <24133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24133#issuecomment-288177028
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's some random Qt 5 application on master. It was unwrapped but when I wrapped it nothing has changed. Any idea what's going on (this is without the patch)?

Yeah, actually I know exactly what's going on.

`kdeWrapper` uses the following to build the environment:
```.nix
  env = buildEnv {
    inherit name meta;
    paths = builtins.map lib.getBin (unwrapped ++ paths);
    pathsToLink = [ "/bin" "/share" "/lib/qt5" "/etc/xdg" ];
  };
```
The old `kdeWrapper` would set up `propagatedUserEnvPkgs` automatically. Now it uses `buildEnv`, which doesn't do that, so we need to go back and set up `propagatedUserEnvPkgs` manually for every KDE package.
