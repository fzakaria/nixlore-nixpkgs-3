From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Fri, 09 Oct 2020 03:57:31 +0000
Message-ID: <76484.c705953781@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-705953781
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This gets a +1 from me. I've been wanting this. Are we actually worried about LTO causing regressions?

My apologies, I should have mentioned I created PR #99922 for this. As for LTO causing regressions it is a possibility but not one I think is worth being concerned about anymore. LTO support which implies `clang` and `lld` brings us closer to what upstream tooling is like for their Linux builds which is good.

Darwin is currently a mystery but it probably doesn't build. `lld` is unsupported there so it needs to be handled. I pushed a commit to place `--enable-linker=lld` behind a conditional to fix this but then realized `overrideCC` selection probably needs some more logic for Darwin. While investigating what needed to be done I learned LTO is broken across Darwin so for now I've asserted LTO doesn't work there. It should build but not with LTO unfortunately. I would appreciate if someone could verify that.
