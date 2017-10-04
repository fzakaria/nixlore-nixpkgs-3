From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Organize KDE packages correctly
Date: Wed, 04 Oct 2017 11:17:02 +0000
Message-ID: <23239.c334124110@nixpkgs.nixlore.dev>
In-Reply-To: <23239@nixpkgs.nixlore.dev>
References: <23239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23239#issuecomment-334124110
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When a package provides a program (not a library) and needs qt5 (not KDE libraries), is the choice to use libsForQt5.callPackage rather than callPackage just stylistic, or is it consequential?

Whether KDE is needed or not, `libsForQt5.callPackage` guarantees that all dependencies are built with the same version of Qt. Using `callPackage`, one must check this condition by hand; in most cases that is quite simple, but I have seen a few cases that are not.
