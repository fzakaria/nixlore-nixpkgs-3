From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 6.5.4 -> 6.6.0
Date: Tue, 05 May 2020 15:52:46 +0000
Message-ID: <86893.c624138771@nixpkgs.nixlore.dev>
In-Reply-To: <86893@nixpkgs.nixlore.dev>
References: <86893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86893#issuecomment-624138771
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds locally with ``nixpkgs-review pr 86893``, but has errors when running.
@xNWDD @evanjs for debugging
```bash
[nix-shell:~/.cache/nixpkgs-review/pr-86893]$ gitkraken
Gtk-Message: 11:50:24.612: Failed to load module "canberra-gtk-module"
Gtk-Message: 11:50:24.613: Failed to load module "canberra-gtk-module"
Error: libsecret-1.so.0: cannot open shared object file: No such file or directory
    at process.func (electron/js2c/asar.js:140:31)
    at process.func [as dlopen] (electron/js2c/asar.js:140:31)
    at Object.Module._extensions..node (internal/modules/cjs/loader.js:922:18)
    at Object.func (electron/js2c/asar.js:140:31)
    at Object.func [as .node] (electron/js2c/asar.js:149:18)
    at Module.load (internal/modules/cjs/loader.js:735:32)
    at Module._load (internal/modules/cjs/loader.js:648:12)
    at Module._load (electron/js2c/asar.js:717:26)
    at Function.Module._load (electron/js2c/asar.js:717:26)
    at Module.require (internal/modules/cjs/loader.js:775:19)

[nix-shell:~/.cache/nixpkgs-review/pr-86893]$ gitkraken --version
Gtk-Message: 11:50:33.861: Failed to load module "canberra-gtk-module"
Gtk-Message: 11:50:33.862: Failed to load module "canberra-gtk-module"
6.6.0
```
