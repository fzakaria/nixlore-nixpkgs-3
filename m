From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Mon, 23 Sep 2019 13:25:48 +0000
Message-ID: <54525.c534097573@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-534097573
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That doesn't prevent capturing `-dev` outputs, right?

It prevents capturing build tools like `cmake`, and this:

> Be more selective than including every store path that has a `/share` subdirectory, but instead check for the actual paths that the app requires (e.g. `/share/applications` or `/share/mime`).

We already [select specific required paths](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh#L56) in the setup hook, which should also eliminate `-dev` outputs.

> Probably looking at the RPATH (`patchelf --print-rpath`) is a decent approximation.

This will break at least packages that: use plugins, use QML, or have kservice (D-Bus) dependencies.

> Filter out `*-dev`.

This seems like a reasonable course of action.
