From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: treesheets segfaults when built from source, but not when installed from cache
Date: Wed, 08 Aug 2018 18:24:58 +0000
Message-ID: <44259.c411504855@nixpkgs.nixlore.dev>
In-Reply-To: <44259@nixpkgs.nixlore.dev>
References: <44259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44259#issuecomment-411504855
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is nice way to show reproduction steps:
```
$ nix-build https://github.com/nixos/nixpkgs/archive/aec217852f2.tar.gz -A treesheets --check
$ ./result/bin/treesheets
```
Except that you should specify proper nixpkgs checkout revision. The `--check` will force rebuild locally.

That said, I've reproduced the issue with above commands even without sandboxing.
```
'g_io_module_load': /nix/store/hy4j0i8kqhydmwbwyx2wq5rfjvad1dvf-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/hy4j0i8kqhydmwbwyx2wq5rfjvad1dvf-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so
'g_io_module_load': /nix/store/hy4j0i8kqhydmwbwyx2wq5rfjvad1dvf-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/hy4j0i8kqhydmwbwyx2wq5rfjvad1dvf-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so
'g_io_module_load': /nix/store/hy4j0i8kqhydmwbwyx2wq5rfjvad1dvf-glib-networking-2.56.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/hy4j0i8kqhydmwbwyx2wq5rfjvad1dvf-glib-networking-2.56.0/lib/gio/modules/libgiognomeproxy.so
fish: “./result/bin/treesheets” terminated by signal SIGSEGV (Address boundary error)
```
However even Hydra build package fails to run, so this is deterministic failure
