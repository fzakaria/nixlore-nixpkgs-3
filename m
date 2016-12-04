From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.6: darwin compatibility
Date: Sun, 04 Dec 2016 06:14:53 +0000
Message-ID: <20455.c264686822@nixpkgs.nixlore.dev>
In-Reply-To: <20455@nixpkgs.nixlore.dev>
References: <20455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20455#issuecomment-264686822
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are mostly just in qtbase/configure. It's just using them to setup the toolchain it looks like.

https://github.com/qt/qtbase/search?p=2&q=xcodebuild

I'm running into facebook/xcbuild#204 when trying to use xcbuild, however. So maybe it's best to just ignore this for this pr and I can submit a patch on this later. Just be aware that I don't think it will run on the Hydra machines because they don't have Xcode installed.
