From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Wed, 28 Nov 2018 15:04:20 +0000
Message-ID: <50596.c442478328@nixpkgs.nixlore.dev>
In-Reply-To: <50596@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#issuecomment-442478328
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I did a preliminary investigation and there are some practical concerns for which I need to know your opinion.

The `androidndk-pkgs.nix` file is basically a set of packages that you want to cross compile with the Android NDK, right?

I'm not sure if putting this file in `androidenv/` is the most logical place. For example, packages built with OpenJDK or Python are also not technically in the same "environment". The purpose of the androidenv component is to encapsulate the Android SDK manager and its plugins.

Do you mind if I put this expression in `pkgs/development/androidndk-packages` ? This is a location where also packages for other kinds of development environments reside, e.g. `pkgs/development/python-modules/`, `pkgs/development/node-modules/` etc. I think this also makes it easier to implement future refactorings of the `androidenv`

The other problem is the Android NDK package -- the newest Android SDK also bundles the NDK as a plugin that you can install with the SDK manager. This is how I integrate the Android NDK in Nixpkgs.

I noticed that `stdenv/cross` supports various kinds of NDK versions. Unfortunately, the `repository2-1.xml` config file provided by Google (that I use in the new generation process) only provides one NDK version, namely: `18b`

Is it still desired to support older NDK versions? If so, then we must package these older NDK versions differently somehow, by using the XML files of older SDK versions.
