From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: "Sign in with google" causes browser to open, without any link
Date: Thu, 19 Dec 2019 14:11:14 +0000
Message-ID: <75903.c567504868@nixpkgs.nixlore.dev>
In-Reply-To: <75903@nixpkgs.nixlore.dev>
References: <75903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75903#issuecomment-567504868
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also zopen seems to need some wrapping, because running directly causes qt5 to complain (so I assume it needs qt wrapping)
Unless zopen will inherit the env of zoom

I guess the fix could be to add --prefix PATH "$out/share/zoom-us" to wrapProgram, so it can find the binary
