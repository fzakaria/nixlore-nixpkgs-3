From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Thu, 08 Aug 2019 11:54:06 +0000
Message-ID: <65399.c519486826@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-519486826
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should avoid custom builders when we can, because they don't allow for composition when different frameworks/languages are used together. This is also the reason why I am splitting `buildPythonPackage` into hooks.

makes sense to me


> @mmlb you might be able to move it to `postInstall`. That way it is wrapped before tests start.

This didn't work. I'm only wrapping the packaged programs, but need to make `python setup.py test` be wrapped. I'm thinking about writing a custom checkPhase that runs a wrapped script.
