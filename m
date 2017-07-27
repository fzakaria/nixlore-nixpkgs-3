From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfsUnstable rc5 fails to build
Date: Thu, 27 Jul 2017 13:39:27 +0000
Message-ID: <27661.c318364893@nixpkgs.nixlore.dev>
In-Reply-To: <27661@nixpkgs.nixlore.dev>
References: <27661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27661#issuecomment-318364893
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you need to temporary downgrade the kernel from 4.12. There is one bug in the buildsystem, which leads to newer code not beeing selected and it falls back to incompatible one. I have not yet figured out why the compile tests in the configure script fails. Actually `-rc5` is supposed to be compatible with `4.12`. I have not yet checked the latest commit, if somebody else fixed the issue. I also don't know if this just breaks on nixos.
