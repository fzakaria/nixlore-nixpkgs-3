From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 7.8.0 -> 7.9.0
Date: Mon, 11 May 2015 14:39:44 +0000
Message-ID: <7801.c100928801@nixpkgs.nixlore.dev>
In-Reply-To: <7801@nixpkgs.nixlore.dev>
References: <7801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7801#issuecomment-100928801
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What concerns me sligthly is that anyone who had `withGUI = false` now gets wxWidgets GUI. Feels like `legacyGUI` should be set to `false` when `withGUI` is but that's difficult to put in.

What I would do instead is keep `wxWidgets` as `withGUI` so that it remains the default for this release and expose the QT5 GUI under a new option. Then in next release we can just make QT5 the default and deal with wxWidgets separately. This means that only people likely to use the recent package are going to be bitten by change of attributes (easily fixable) rather than suddenly getting `wxWidgets` which with its dependencies is too heavy to just be pulled in randomly. Consider `mkvtoolnix` being used on a server, with this change suddenly we're pulling in `wxWidgets`…
