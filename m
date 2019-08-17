From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Sat, 17 Aug 2019 21:11:04 +0000
Message-ID: <66796.c522270839@nixpkgs.nixlore.dev>
In-Reply-To: <66796@nixpkgs.nixlore.dev>
References: <66796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796#issuecomment-522270839
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can't we just use `wrapQtAppsHook` directly in the `anki` derivation?

The OP post says:

> ... by inheriting the hook from the `pyqtwebengine` so that QT versions match.

If we do it directly, we would need add asserts to keep QT versions used in `anki` and `pyqtwebengine` synchronized, or something similarly pointless.
