From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Sun, 16 Oct 2016 09:05:35 +0000
Message-ID: <18729.c254035760@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-254035760
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp I'm a bit surprised myself. I've started with adding `NIX_LDFLAGS= "-rpath ${libgeotiff}/lib";`, but that didn't help even though `otool -l` clearly displayed that rpath was applied. This was the part where I tried to look into how rpath works on OSX and learnt about `otool -D`. Seeing no path in the id of libgeotiff.dylib it became apparent what needs to be done.
