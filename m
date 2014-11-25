From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia -> 0.3.3
Date: Tue, 25 Nov 2014 18:28:28 +0000
Message-ID: <5126.c64447277@nixpkgs.nixlore.dev>
In-Reply-To: <5126@nixpkgs.nixlore.dev>
References: <5126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5126#issuecomment-64447277
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c could you please try to build this and check whether
>
> ```
> strace -ttT julia -e "exit()" 2>&1 | grep sys.so
> ```
>
> returns something like
>
> ```
> open("/nix/store/48784vljgxgfkywrgrhs0s6fpk2i3r26-julia-0.3.3/bin/../lib/julia/sys.so", O_RDONLY|O_CLOEXEC) = 14 <0.000223
> ```
>
> For whatever reason `sys.so` was not part of the `0.3.2` nix build from hydra, although it is present when I build the nix expression myself. Not clear to me why.

Yes, strace shows sys.so is at least read. Not sure what would
timestamps buy me in this check, though. Applied.
