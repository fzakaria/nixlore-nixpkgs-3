From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Fri, 20 Dec 2019 15:08:07 +0000
Message-ID: <75888.c567956670@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-567956670
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not completely because that's only one use of `tar` that could fail. The second can fail in the same way. I experimented with it and was able to make `tar` produce the same error when tar'ing up 
`/nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23`.

It can also fail in building the final tar as mentioned here https://github.com/NixOS/nixpkgs/pull/75911#issuecomment-567723248
