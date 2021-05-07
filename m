From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 07 May 2021 02:23:22 +0000
Message-ID: <43795.c834011157@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-834011157
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like **static GTK executables are now dead** (for C, and otherwise):

A change to the build system broke my fix, and a PR to fix it again was rejected with

> I still don't want to support a static build

* https://gitlab.gnome.org/GNOME/gtk/-/issues/3774
* https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/3519

This is disappointing, especially because the fix would be trivial.

Looks like developers who would like to build static executables should no longer choose GTK.

Or we need to patch the build system in nixpkgs.
