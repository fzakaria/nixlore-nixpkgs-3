From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.6.6 -> 0.6.7
Date: Mon, 06 May 2019 15:52:00 +0000
Message-ID: <60769.c489671720@nixpkgs.nixlore.dev>
In-Reply-To: <60769@nixpkgs.nixlore.dev>
References: <60769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60769#issuecomment-489671720
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, this worked. Hmmm, really weird that you could build it before changing the hash.

Yup, works like this! The app launches. I trust that you checked whether it actually does the right thing.

Usually you can do `nix-build -A rambox --check`. But here it doesn't do what you want because `rambox` is a derivation that wraps the derivation you're interested in rebuilding. And `--check` doesn't recursively rebuild everything, because that would rebuild your entire system ;)


So what you can do is:

1. Delete the wrapper: `rm result && nix-store --delete /nix/store/zqrz9nccn43rz0wbpi1i8k4ph2jwwjfq-rambox-0.6.7`
2. Figure out what the actual derivation is (hint: it's called `rambox-bare` and mentioned in `result/bin/rambox`)
3. Remove that: `nix-store --delete /nix/store/pcg93blibcf6qb3d0xjwhqcbdmpaq0vf-rambox-bare-0.6.7`
4. Rebuild rambox `nix-build -A rambox`
