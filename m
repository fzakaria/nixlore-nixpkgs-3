From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson: Unknown compiler for cross compilation
Date: Tue, 28 Apr 2020 22:26:40 +0000
Message-ID: <86229.c620887618@nixpkgs.nixlore.dev>
In-Reply-To: <86229@nixpkgs.nixlore.dev>
References: <86229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86229#issuecomment-620887618
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I reproduced the same problem too. The real reason is that meson still wants a native compiler, because https://github.com/NixOS/nixpkgs/issues/86229 hasn't landed that. I have half a mind to back-port the needed parts ASAP, but the more cautious thing to do is add to meson:

```nix
depsHostHostPropagated = [ pkgsHostHost.stdenv.cc ];
```
That way anything that uses meson always has a never compiler.
