From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Fri, 05 Aug 2016 18:10:48 +0000
Message-ID: <16752.c237922381@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-237922381
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a full-time Android engineer, I'm seeing two use cases which suggest two approaches to the problem.

1) CI environments, for which NixOS is ideally suited in general. Reproducible builds are easiest to manage through an environment tailored for this use case. The Android command-line tools do not make this easy or possible, so it falls on distribution packaging to provide consistent dependencies and build environments. The existing `androidenv` packaging provides for this case. Incidentally, I have written a [python script](https://github.com/tadfisher/android-sdk-updater) which wraps the SDK tools to provide similar functionality for any environment; however it is not exactly "reproducible" because the Android SDK tools do not allow fetching specific package revisions, only the latest.

2) Development environments, specifically for developers using Android Studio, for which NixOS packaging gets in the way. Waiting for support library updates and such to be packaged would be a severe hassle for me, so I'd prefer removing the dependency on `androidenv` from the `idea.android-studio` derivation and letting Studio manage the SDK in my home directory.

I'm not convinced a full FHS hierarchy is necessary to achieve (2). What I would suggest is for Nix to package _just_ the 32-bit binaries which cause problems and to have users fudge the path themselves or manually create emulator images using the Nix-patched binaries. The problems I care about daily are not running emulators but simply keeping the Java libraries and Maven repos up to date, and there are plenty of alternative solutions to running the official emulator.
