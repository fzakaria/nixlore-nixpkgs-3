From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth-editor: use qt's mkDerivation
Date: Fri, 01 Nov 2019 18:31:52 +0000
Message-ID: <72465.r310624948@nixpkgs.nixlore.dev>
In-Reply-To: <72465@nixpkgs.nixlore.dev>
References: <72465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72465#pullrequestreview-310624948
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This program is already wrapped, so `wrapQtAppsHook` will ignore wrapping it. This is because it ignores scripts.

What you can do is use `wrapQtApp` in place of `wrapProgram` and set `dontWrapQtApps = true;` as we're wrapping manually. You should then remove `makeWrapper` from this expression.
