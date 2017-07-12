From: "Hinidu" <Hinidu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unity3D: build or package games fpr NixOS
Date: Wed, 12 Jul 2017 06:40:13 +0000
Message-ID: <27300.c314669200@nixpkgs.nixlore.dev>
In-Reply-To: <27300@nixpkgs.nixlore.dev>
References: <27300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27300#issuecomment-314669200
X-GitHub-Login: Hinidu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann thank you for suggestion I will look into `steam-run`.
If I'm trying to run executable without any modifications I get `The file 'c1.x86_64' doesn't exist or could not be executed.` if I understood correctly this misleading error means that it can't find the specified linker `/lib64/ld-linux-x86-64.so.2` because the file itself obviously exists.
I found that for Unity3D itself linker is changed to `gcc-wrapper/nix-support/dynamic-linker`, so I found it in my `/nix/store` and set it with `patchelf --set-interpreter`.
After that I get the error:
```
Failed to execute process './c1.x86_64'. Reason:
exec: Permission denied
```
Also I've run `find . -name '*.so' | xargs ldd` and found that linker can't find some dynamic libraries. If I remember correctly I didn't fix all of them using `LD_LIBRARY_PATH` or explicit installation of respective packages to put these libraries into `/nix/store/*user-environment/lib`. Maybe I should try to make all dynamic libraries used in '*.so' files and it should fix the problem?
By the way `ldd` on executable itself also give me `Permission denied` error just like if I try to execute it. (`sudo` doesn't help).
