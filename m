From: "sly010" <sly010@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.6 on Darwin doesn't build
Date: Tue, 20 Sep 2016 19:16:09 +0000
Message-ID: <18223.c248403298@nixpkgs.nixlore.dev>
In-Reply-To: <18223@nixpkgs.nixlore.dev>
References: <18223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18223#issuecomment-248403298
X-GitHub-Login: sly010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens is go calls into C.FetchPEMRoots() which then supposed to call into some MacOSX framework but instead it segfaults. Interestingly the segfault only happens with go built with nix.
Something very similar happened when I tried to use MacOSX's native fsevents on Darwin/Go/Nix.
I couldn't resolve the issue, but compiling the exact same code with a non-nix go worked.

I am starting to suspect the underlying issue is somewhere around go linking to MacOSX Frameworks, then nix messing up those links. Just a theory.

Of course if go just loads the certs from $SSL_CERT_FILE and avoids calling MacOSX code altogether, that will resolve this issue, but there is still something fishy going on.
