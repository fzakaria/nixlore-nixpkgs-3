From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: init at 1.4.6
Date: Sat, 05 Mar 2016 00:26:54 +0000
Message-ID: <13667.c192535176@nixpkgs.nixlore.dev>
In-Reply-To: <13667@nixpkgs.nixlore.dev>
References: <13667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13667#issuecomment-192535176
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to add a search path or it won't be able to find it during runtime. Look for an example over [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/emulators/retrofe/default.nix). The executable is wrapped in `postInstall` which adds `'${GST_PLUGIN_PATH}/lib/gstreamer-1.0'` to `GST_PLUGIN_PATH`. `GST_PLUGIN_PATH` is defined via `let` on top of the derivation. That way `propagatedBuildInputs` won't be needed (just a normal `buildInput`) cause the plugin path is within the store.

You might have luck by using `$GST_PLUGIN_SYSTEM_PATH_1_0` without defining the search path yourself.

**Update**: I'm sorry I got this wrong, the current problem is that it doesn't build (it's likely that you will the need the wrapper afterwards anyway). I will look into the building problem tomorrow. It's however very likely that it doesn't find gstreamers plugins cause they aren't all in one directory but scattered through different store paths. My example from above shows one way to handle this as well. Maybe you can either define multiple include variables for each search path (as I did for retrofe) or if the build systems allows it you can add multiple paths to one include variable.
