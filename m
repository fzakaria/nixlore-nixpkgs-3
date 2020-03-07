From: "dmeijboom" <dmeijboom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: use autoPatchelfHook
Date: Sat, 07 Mar 2020 10:23:22 +0000
Message-ID: <81918.c596071807@nixpkgs.nixlore.dev>
In-Reply-To: <81918@nixpkgs.nixlore.dev>
References: <81918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81918#issuecomment-596071807
X-GitHub-Login: dmeijboom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested it but unfortunately doesn't seem to work (running `pulumi up` in my python project):
```
Previewing update (dev):

error: failed to load language plugin python: could not read plugin [/home/dmeijboom/.nix-profile/bin/pulumi-language-python] stdout: EOF
```

Running `pulumi-language-python` throws a segfault (gdb output):
```
Starting program: /nix/store/0q9i1hfs3bbxgz0lz1qz9w0np3plj97g-user-environment/bin/pulumi-language-python 

Program received signal SIGSEGV, Segmentation fault.0x00007ffff7fd7aeb in dl_main () from /nix/store/dp9nhj3ng2hw3cfn0x0w867z0d3kp0i7-glibc-2.30/lib/ld-linux-x86-64.so.2
```

Would be nice if that can be fixed since your version is better :+1:
