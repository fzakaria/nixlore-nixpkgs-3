From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freetype: include/freetype2 symlink
Date: Tue, 01 Nov 2016 17:52:43 +0000
Message-ID: <20035.c257639755@nixpkgs.nixlore.dev>
In-Reply-To: <20035@nixpkgs.nixlore.dev>
References: <20035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20035#issuecomment-257639755
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`flattenInclude` is only used in `freetype`, `pixman`, and `cairo`, but I don't think I understand what the thinking is behind it as it seems really extreme to me. I'm wary of changing `include` paths, though, as just building those three packages probably isn't enough to gauge the impact on user code, and I don't want to break everyone's stuff.
