From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: init at 0.99
Date: Tue, 11 Dec 2018 21:24:38 +0000
Message-ID: <51796.rc240796301@nixpkgs.nixlore.dev>
In-Reply-To: <51796.rc240727462@nixpkgs.nixlore.dev>
References: <51796@nixpkgs.nixlore.dev> <51796.rc240727462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51796#discussion_r240796301
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dsview/default.nix b/pkgs/applications/science/electronics/dsview/default.nix
> @@ -0,0 +1,89 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, cmake, autoreconfHook,
> +glib, libzip, boost, libserialport, fftw, qtbase,
> +python3, check, libusb, libftdi, libudev, alsaLib,

I checked and it is indeed [a dependency](https://github.com/DreamSourceLab/DSView/blob/b31f432a4765e88784772d3416721436bce6dbe4/libsigrok4DSL/configure.ac#L256) of libsigrok4dsl.

What is odd tough is that even if I completly remove it, the `./configure` step still seems to find it:
```
Detected libraries:
[...]
  - libudev >= 151: yes (239)
[...]
```

I tought that is exactly what nix should prevent? Or is systemd kind of a available everywhere by default?

Also another question I don't understand is: Why can't the alias not be used here? I think libudev makes is much clearer what is used as a dependency than systemd. Especially if we think about potentially spliting a package in the future. Am I missing something here?
