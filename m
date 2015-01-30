From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add sstp client.
Date: Fri, 30 Jan 2015 19:31:47 +0000
Message-ID: <6064.c72256673@nixpkgs.nixlore.dev>
In-Reply-To: <6064@nixpkgs.nixlore.dev>
References: <6064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6064#issuecomment-72256673
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've amended the commit to use $(out) in configureFlags (BTW - why does this work when $out doesn't?)

Because $out is effectively escaped (prevented from being interpreted as
a shell expansion) by Nix and stdenv code, and so is $(out). But the 
latter is immediately interpreted by make, so it happens to work.
