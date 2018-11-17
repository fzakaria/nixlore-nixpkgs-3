From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCAD 5 unable to render 3D models
Date: Sat, 17 Nov 2018 19:19:39 +0000
Message-ID: <49090.c439640906@nixpkgs.nixlore.dev>
In-Reply-To: <49090@nixpkgs.nixlore.dev>
References: <49090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49090#issuecomment-439640906
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing this. It appears the issue is that 3D model importation is implemented via plugins which are shared libraries. These are found in `/nix/store/...-kicad-5.0.1/lib/kicad/plugins/3d`. However, the code which searches for these plugins (https://github.com/KiCad/kicad-source-mirror/blob/abe1ffabda2df3d13f2224917906f89826a30c8d/3d-viewer/3d_cache/3d_plugin_manager.cpp#L151) makes assumptions which don't hold for NixOS. Thus, the search attempt fails, as shown by strace:
```
[pid 15839] stat("/nix/store/qqa0fy130586yk8fx3zksir1kyz3k7ha-kicad-5.0.1/nix/store/qqa0fy130586yk8fx3zksir1kyz3k7ha-kicad-5.0.1/lib/kicad/plugins/3d", 0x7ffc52d03320) = -1 ENOENT (No such file or directory)
```

A temporary workaround is as follows, which uses the user-local search path:
```
$ mkdir -p ~/.kicad/plugins
$ cd ~/.kicad/plugins
$ ln -s /nix/store/qqa0fy130586yk8fx3zksir1kyz3k7ha-kicad-5.0.1/lib/kicad/plugins/3d
```

This hack will need fixing whenever kicad is updated, of course.

cc @berce
