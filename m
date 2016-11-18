From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #17145 from kalhauge/haskell_darwin_dyld"
Date: Fri, 18 Nov 2016 19:59:27 +0000
Message-ID: <20494.c261627470@nixpkgs.nixlore.dev>
In-Reply-To: <20494@nixpkgs.nixlore.dev>
References: <20494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20494#issuecomment-261627470
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It causes a problem because cairo depends on the ImageIO framework on darwin, which is impure and has its own copy of libpng, but libpng is also made an indirect build input of the pango haskell package. So at link time ImageIO resolves libpng to the nixpkgs libpng instead of its impure copy, which has different symbol names.
