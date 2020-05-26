From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Tue, 26 May 2020 16:41:05 +0000
Message-ID: <88213.c634140146@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-634140146
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Progress: I got gcc to build, but building `hello` and `nix-copy-closure`ing it to my linux box results in this:
> 
> ```
> Inconsistency detected by ld.so: get-dynamic-info.h: 146: elf_get_dynamic_info: Assertion `info[DT_RUNPATH] == NULL' failed!
> ```

Does `/nix/store/...-glibc-2.30/lib/ld-linux-x86-64.so.2` give the same failed assertion? 
Might want to dump the contents of `readelf -d /nix/store/...-glibc-2.30/lib/ld-linux-x86-64.so.2`. It shouldn't have any RUNPATHs/RPATHs.
