From: "JonnyHaystack" <JonnyHaystack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install polybar with i3 support using `--arg i3Support`
Date: Wed, 22 May 2019 16:16:00 +0000
Message-ID: <61724.c494872024@nixpkgs.nixlore.dev>
In-Reply-To: <61724@nixpkgs.nixlore.dev>
References: <61724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61724#issuecomment-494872024
X-GitHub-Login: JonnyHaystack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also finding this a problem. However I am unable to get it working even doing it how @danielakhterov did it (I think).
What I did was:
1. Edit ~/.nix-defexpr/channels/nixpkgs/pkgs/applications/misc/polybar/default.nix and set i3GapsSupport and pulseSupport to true instead of false
2. Ran `nix-env -i polybar`

What happened was:
- The build seemed to complete successfully
- But the installation part failed:
```
[ 94%] Built target polybar
Scanning dependencies of target polybar-msg
[ 95%] Building CXX object bin/CMakeFiles/polybar-msg.dir/ipc.cpp.o
[ 96%] Building CXX object bin/CMakeFiles/polybar-msg.dir/utils/env.cpp.o
[ 97%] Building CXX object bin/CMakeFiles/polybar-msg.dir/utils/file.cpp.o
[ 98%] Building CXX object bin/CMakeFiles/polybar-msg.dir/utils/string.cpp.o
[100%] Linking CXX executable polybar-msg
[100%] Built target polybar-msg
glibPreInstallPhase
installing
install flags: SHELL=/nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash gsettingsschemadir=/nix/store/35w2gl3hd5zil1yi6svny6ha23mqlb34-polybar-3.3.1/share/gsettings-schemas/polybar-3.3.1/glib-2.0/schemas/ install
[  5%] Built target xpp
[  8%] Built target i3ipc++
[ 92%] Built target poly
[ 94%] Built target polybar
[100%] Built target polybar-msg
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/35w2gl3hd5zil1yi6svny6ha23mqlb34-polybar-3.3.1/share/doc/polybar/config
-- Installing: /nix/store/35w2gl3hd5zil1yi6svny6ha23mqlb34-polybar-3.3.1/share/bash-completion/completions/polybar
-- Installing: /nix/store/35w2gl3hd5zil1yi6svny6ha23mqlb34-polybar-3.3.1/share/zsh/site-functions/_polybar
-- Installing: /nix/store/35w2gl3hd5zil1yi6svny6ha23mqlb34-polybar-3.3.1/share/zsh/site-functions/_polybar_msg
-- Installing: /nix/store/35w2gl3hd5zil1yi6svny6ha23mqlb34-polybar-3.3.1/share/man/man1/polybar.1
-- Installing: /nix/store/35w2gl3hd5zil1yi6svny6ha23mqlb34-polybar-3.3.1/bin/polybar
-- Installing: /nix/store/35w2gl3hd5zil1yi6svny6ha23mqlb34-polybar-3.3.1/bin/polybar-msg
mv: cannot move '/nix/store/35w2gl3hd5zil1yi6svny6ha23mqlb34-polybar-3.3.1/bin/polybar' to '/nix/store/35w2gl3hd5zil1yi6svny6ha23mqlb34-polybar-3.3.1/bin/.polybar-wrapped': No such file or directory
builder for '/nix/store/9igkc9vjj1ybq3iizm5cixj8p82ilkdx-polybar-3.3.1.drv' failed with exit code 1
error: build of '/nix/store/9igkc9vjj1ybq3iizm5cixj8p82ilkdx-polybar-3.3.1.drv' failed
```

Full output: https://pastebin.com/NCMfBZGq

Not sure what I'm doing wrong

EDIT: I can actually use the binaries just fine if I copy them into my ~/bin, but I'd like to know the proper way to do this

EDIT2: Scratch that. Predictably, it breaks after the next time I run nix-collect-garbage -d
