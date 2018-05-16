From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATK gobject introspection broken on macOS
Date: Wed, 16 May 2018 17:55:38 +0000
Message-ID: <40599.c389609503@nixpkgs.nixlore.dev>
In-Reply-To: <40599@nixpkgs.nixlore.dev>
References: <40599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40599#issuecomment-389609503
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either problem is with the `meson` patch or the `gobjectIntrospection` one.

```ShellSession
$ cat (nix-build -A atk.dev --system x86_64-darwin)/share/gir-1.0/Atk-1.0.gir | grep shared-library
             shared-library="/nix/store/j5vlkkv64p7ppq27j4xvh7qn5aihlc5z-atk-2.28.1/lib/@rpath/libatk-1.0.0.dylib"
$ cat (nix-build -A atk.dev --system x86_64-linux)/share/gir-1.0/Atk-1.0.gir | grep shared-library
             shared-library="/nix/store/32d67c4dsgqzsll3jm33pksa1dq167z9-atk-2.28.1/lib/libatk-1.0.so.0"
```
