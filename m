From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Wed, 18 Nov 2020 17:37:24 +0000
Message-ID: <64319.c729837272@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-729837272
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm
I'm not sure what was the problem with  the hash for`cling.unwrapped.clingSrc`, it should be reproducible. I am now hitting #100498 with `cling.unwrapped.src`:
```
diff -r /nix/store/rpyhgx4qp84d4qnga4h5dhxknjq70yl7-clang-354b25b/.git/objects/info/packs /nix/store/h1zjzpsqz8fsm58y2nm3r0h7pjkad42s-clang-354b25b/.git/objects/info/packs
1c1
< P pack-b71b517752f9e911d7fc8ad442b6a72203e7cfa3.pack
---
> P pack-96b9531706bd11d1ce56acad6279fdfb1cd228ce.pack
Only in /nix/store/h1zjzpsqz8fsm58y2nm3r0h7pjkad42s-clang-354b25b/.git/objects/pack: pack-96b9531706bd11d1ce56acad6279fdfb1cd228ce.idx
Only in /nix/store/h1zjzpsqz8fsm58y2nm3r0h7pjkad42s-clang-354b25b/.git/objects/pack: pack-96b9531706bd11d1ce56acad6279fdfb1cd228ce.pack
Only in /nix/store/rpyhgx4qp84d4qnga4h5dhxknjq70yl7-clang-354b25b/.git/objects/pack: pack-b71b517752f9e911d7fc8ad442b6a72203e7cfa3.idx
Only in /nix/store/rpyhgx4qp84d4qnga4h5dhxknjq70yl7-clang-354b25b/.git/objects/pack: pack-b71b517752f9e911d7fc8ad442b6a72203e7cfa3.pack
```
I think it needs to be rewritten to not use `leaveDotGit`
