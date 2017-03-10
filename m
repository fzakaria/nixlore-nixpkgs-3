From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator can't locate Qt libraries
Date: Fri, 10 Mar 2017 23:13:52 +0000
Message-ID: <23562.c285811048@nixpkgs.nixlore.dev>
In-Reply-To: <23562@nixpkgs.nixlore.dev>
References: <23562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23562#issuecomment-285811048
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In release-17.03 you won't have to set LIBS. Tested just now. I added qtcreator, qt5.full, gcc, gdb, cmake, gnumake to my environment (with nix-env, should be the same as with environment.systemPackages). So qt finds itself.

I remember now that qt is special in nix due to how it looks up certain things relative to $NIX_PROFILES. (Confirmed with "QML_IMPORT_TRACE=1 qtcreator".) It won't find 3rd party libraries though.

AFAICT, how to compose development environment with qtcreator is an unsolved problem. Even nix-shell isn't a fully working solution due to qtcreator being a wrapper that overrides things like QML2_IMPORT_PATH.
