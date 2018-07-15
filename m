From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Sun, 15 Jul 2018 13:55:52 +0000
Message-ID: <43559.c405093779@nixpkgs.nixlore.dev>
In-Reply-To: <43559@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#issuecomment-405093779
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I can't comment on `cachix`, as I haven't had a chance to compile that on macOS yet.

I believe this stuff 
https://github.com/NixOS/nixpkgs/blob/2dc883159162f9c1d198092cfd4ccb62904bd36a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L207-L210

should be really passed via response files.

And while we do

https://github.com/NixOS/nixpkgs/blob/2dc883159162f9c1d198092cfd4ccb62904bd36a/pkgs/build-support/bintools-wrapper/setup-hook.sh#L26-L28

I think we should just not have `$out/lib` unless it contains proper libraries.
