From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbfs service: Do not assume fuse is installed
Date: Fri, 22 Nov 2019 19:47:24 +0000
Message-ID: <73930.c557669121@nixpkgs.nixlore.dev>
In-Reply-To: <73930@nixpkgs.nixlore.dev>
References: <73930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73930#issuecomment-557669121
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, we've actually hardcoded fusermount in `kbfs` 
* https://github.com/NixOS/nixpkgs/blob/9995881b791e101e08012d1a180420c9cf0cd344/pkgs/tools/security/keybase/fix-paths-kbfs.patch#L10

But I think this might have had unintended side-effects.
I believe this needs to be suid, which it won't when it's in the /nix/store.
That's why the path here is at `/run/wrappers`.
