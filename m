From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Help needed] Openmodelica 1.13.0 [WIP]
Date: Sun, 03 Feb 2019 13:27:44 +0000
Message-ID: <54383.c460051728@nixpkgs.nixlore.dev>
In-Reply-To: <54383@nixpkgs.nixlore.dev>
References: <54383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54383#issuecomment-460051728
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar problem with `mpich`. The solution was use `patchelf` in `preFixup` and set the rpath manually to the nix store path. Something along those lines:
```
patchelf --set-rpath "$out/lib" <the-binary-in-question>
```
