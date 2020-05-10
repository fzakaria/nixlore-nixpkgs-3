From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 6.5.4 -> 6.6.0
Date: Sun, 10 May 2020 20:55:01 +0000
Message-ID: <86893.c626388302@nixpkgs.nixlore.dev>
In-Reply-To: <86893@nixpkgs.nixlore.dev>
References: <86893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86893#issuecomment-626388302
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds locally with `nixpkgs-review pr 86893`, but has errors when running.
> @xNWDD @evanjs for debugging
> 
> ```shell
> [nix-shell:~/.cache/nixpkgs-review/pr-86893]$ gitkraken
> Gtk-Message: 11:50:24.612: Failed to load module "canberra-gtk-module"
> Gtk-Message: 11:50:24.613: Failed to load module "canberra-gtk-module"
> Error: libsecret-1.so.0: cannot open shared object file: No such file or directory
>     at process.func (electron/js2c/asar.js:140:31)
>     at process.func [as dlopen] (electron/js2c/asar.js:140:31)
>     at Object.Module._extensions..node (internal/modules/cjs/loader.js:922:18)
>     at Object.func (electron/js2c/asar.js:140:31)
>     at Object.func [as .node] (electron/js2c/asar.js:149:18)
>     at Module.load (internal/modules/cjs/loader.js:735:32)
>     at Module._load (internal/modules/cjs/loader.js:648:12)
>     at Module._load (electron/js2c/asar.js:717:26)
>     at Function.Module._load (electron/js2c/asar.js:717:26)
>     at Module.require (internal/modules/cjs/loader.js:775:19)
> 
> [nix-shell:~/.cache/nixpkgs-review/pr-86893]$ gitkraken --version
> Gtk-Message: 11:50:33.861: Failed to load module "canberra-gtk-module"
> Gtk-Message: 11:50:33.862: Failed to load module "canberra-gtk-module"
> 6.6.0
> ```

Okay, so I think I misread this at first...
I initially thought you meant it wouldn't open at all.
After getting a VM for 18.04 set up, I can see the same errors.
However.... I'm going to wager this might not be supported

After digging a little deeper, as things initially _seem_ fine in ldd...

```
ldd /nix/store/ip7azp5lx4l7faqckw8s86vy9ri3p374-gitkraken-6.6.0/share/gitkraken/gitkraken | rg not
/nix/store/ip7azp5lx4l7faqckw8s86vy9ri3p374-gitkraken-6.6.0/share/gitkraken/gitkraken: 
/lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.28' not found
(required by /nix/store/q5610fnxykkwl3miv86cs2rg5v31hrwv-glib-2.64.1/lib/libglib-2.0.so.0)
```

I have _no_ idea what our GLIBC compatibility story looks like for older versions of NixOS, let alone older versions of other distros.

At any rate, I was able to run this all just fine without these errors on a NixOS vm with an empty config + gitkraken + i3, so I don't think this is dependency-based, and seems to be related to Bionic Beaver using a different glibc, if I understand correctly.
