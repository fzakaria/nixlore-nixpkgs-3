From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson produces incorrect rpath for local libraries
Date: Fri, 24 Nov 2017 16:11:42 +0000
Message-ID: <31222.c346861255@nixpkgs.nixlore.dev>
In-Reply-To: <31222@nixpkgs.nixlore.dev>
References: <31222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31222#issuecomment-346861255
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko What we actually want is a hybrid of the two variants: this patch plus `patchelf --strip-rpath` in `PatchElf.fix_rpath`. **Edit:** We might not need the strip prevention, since we would only be making the rpath shorter.
