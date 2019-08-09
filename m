From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: fix QT wrapping
Date: Fri, 09 Aug 2019 02:05:25 +0000
Message-ID: <66322.c519749850@nixpkgs.nixlore.dev>
In-Reply-To: <66322@nixpkgs.nixlore.dev>
References: <66322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66322#issuecomment-519749850
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit stuck with how to proceed. Moving the wrapping to `preFixup`/`postFixup` is fine, but I'm not sure what using `mkDerivationWith` buys me.

Also, from my understanding the way forward is to use declarative wrappers, however if I use `wrapQtAppsHook` then I end up setting `dontWrapQtApps = true` and manually calling `wrapProgram` anyway.

Finally, I can't find a way to avoid double-wrapping the binaries (once for Python libs, once for QT). But that just seems to be the way it works at the moment.

Between the wrappers being reworked and the recent QT changes it's sometimes hard to differentiate between "new best practices" and deprecated patterns :-).
