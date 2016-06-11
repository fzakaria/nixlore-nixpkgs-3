From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2nix: 20160307 -> 0.1.0
Date: Sat, 11 Jun 2016 10:09:30 +0000
Message-ID: <16103.c225349618@nixpkgs.nixlore.dev>
In-Reply-To: <16103@nixpkgs.nixlore.dev>
References: <16103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16103#issuecomment-225349618
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

back to:

> ./result has no bin directory
> annoying for users

I think we should better describe who are the **users**.
1. If users are those who use `nix-build` they are doing package _development_ more than _using_ it. It this case they can `nix-build -A foo.all` or `nix-build -A foo.bin` as @vcunat said. It's more about default result from `nix-build` and it's not an issue for `buildGoPackage` only.
2. If users are those who use `nix-env -i foo` we don't need to target `foo.bin` in `all-packages` because `bin` results will be available in `nix-profile` even now.
3. If users are Go developers that wants to use `nix` as their _vendoring_ tool IMO we need to write it as separate user story that will include usage of `go2nix` + `nix-shell` that I haven't touched yet.

So the steps I can do next:
- document `nix-build` behaviour in https://github.com/NixOS/nixpkgs/pull/16129 for p. 1
- point `all-packages` to full `buildGoPackage` and remove `.bin` for p. 2
- work on full Go + Nix developer workflow  for p. 3

How about that?

CC: @cstrahan
