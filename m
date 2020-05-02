From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: sky: 2.1.7369 -> 2.1.7520
Date: Sat, 02 May 2020 01:38:05 +0000
Message-ID: <85381.c622650287@nixpkgs.nixlore.dev>
In-Reply-To: <85381@nixpkgs.nixlore.dev>
References: <85381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85381#issuecomment-622650287
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couple of things:
> 
>   1. forget about the manual patching using patchelf, just use `autoPatchelfHook`
> 
>   2. qt5.mkDerivation is for building from source, so use qt.wrapQtAppsHook instead (you don't have to manually patch the files if they are in the right place)

Should both be combined? Tried that with d7daf130e617d43a4e3b8892b011b3ffa39b834c and it also results in the application re-spawning itself infinitely. :thinking:

Leaving `autoPatchelfHook` out leads to
```
/nix/store/nvsv2p358lqvyi3jx6bmgix9yhp752i8-sky-2.1.7520.1/bin/sky: line 10: /nix/store/nvsv2p358lqvyi3jx6bmgix9yhp752i8-sky-2.1.7520.1/bin/.sky-wrapped: No such file or directory
```

Leaving `qt5.wrapQtAppsHook` out leads to
```
sky: /nix/store/8zxiz4i59h1c7qfk5zg23x1bfzzyykiq-curl-7.68.0/lib/libcurl.so.4: no version information available (required by /nix/store/368g2wlj6s63yixblks7ivx2g9nbk8sv-sky-2.1.7520.1/bin/lib64/libsipw.so.1)
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (Speicherabzug geschrieben)
```

>   3. see if you can get rid of the vendored libraries if the ones we carry in nixpkgs work in their stead

Did that (I hope) in 22beae3790a273de3fe29270c3f0cecee37b01e3 and it doesn't seem to negatively affect anything. :tada:
