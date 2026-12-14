From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmodelica: 1.27.1: re-add after removal of stale package
Date: Mon, 14 Dec 2026 14:22:09 +0000
Message-ID: <538355.c7702128364@nixpkgs.nixlore.dev>
In-Reply-To: <538355@nixpkgs.nixlore.dev>
References: <538355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538355#issuecomment-7702128364
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master; fix for qt6 6.12:

- `CrashReportDialog.cpp`: `QFileInfo` no longer included transitively → `postPatch` adds `#include <QFileInfo>`
- built + install checks pass on x86_64-linux
