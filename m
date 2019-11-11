From: "robashton" <robashton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libX11 dev-dependency in intel-media-driver causes runtime problems
Date: Mon, 11 Nov 2019 19:52:03 +0000
Message-ID: <73236.c552589001@nixpkgs.nixlore.dev>
In-Reply-To: <73236@nixpkgs.nixlore.dev>
References: <73236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73236#issuecomment-552589001
X-GitHub-Login: robashton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked further into it - and it looks like the driver helpfully calls out to dlopen for a few of these libraries, which are *not* linked - they're just made available during the build process.

I think the *correct* approach, from my reading - is to add options to the nix package for enableX11 (and enableDrm - libva-drm being loaded in much the same way), and then to explicitly add them to the linking process via additional flags to the build process if they've been enabled. 

In this way, they'll actually be linked sensibly and calls to dlopen will then succeed (in theory, from my reading, etc etc - I'm sure there is a gap between what I've understood and how it works in practise, but it's in this neighborhood for sure?)
