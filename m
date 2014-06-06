From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chore: change uses of sed in scripts to ${gnused}/bin/sed
Date: Fri, 06 Jun 2014 20:31:30 +0000
Message-ID: <2853.c45381089@nixpkgs.nixlore.dev>
In-Reply-To: <2853@nixpkgs.nixlore.dev>
References: <2853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2853#issuecomment-45381089
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of stdenvNative until now. I grepped for it and found some comments about it in pkgs/stdenv/default.nix:

```
  # The native (i.e., impure) build environment.  This one uses the
  # tools installed on the system outside of the Nix environment,
  # i.e., the stuff in /bin, /usr/bin, etc.  This environment should
  # be used with care, since many Nix packages will not build properly
  # with it (e.g., because they require GNU Make).
  stdenvNative = (import ./native {
```

It seems a bit odd to me to use stdenvNative and then bypass the tools in that stdenv with pure variants like ${gnused}/bin/sed. Why not use a more pure stdenv in the first place? What about the other tools in stdenv like make, grep, etc... should those too use ${make}/bin/make ...?

Am I missing something?
