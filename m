From: "majkrzak" <majkrzak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-nixos: Could not initialize GLX, Aborted (core dumped)
Date: Sat, 16 Jan 2021 10:33:53 +0000
Message-ID: <82959.c761541061@nixpkgs.nixlore.dev>
In-Reply-To: <82959@nixpkgs.nixlore.dev>
References: <82959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-761541061
X-GitHub-Login: majkrzak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't `export QT_XCB_GL_INTEGRATION=none` https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-657306112 be added to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh or https://github.com/NixOS/nixpkgs/blob/355df33432ac534ba2184714850c366708c84cf5/pkgs/development/libraries/qt-5/5.15/default.nix#L190 ?

I'm currently solving this by adding `qtWrapperArgs = [ ''--set QT_XCB_GL_INTEGRATION none'' ];` to my derivation.
