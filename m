From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deepin: use qt5.mkDerivation where needed, cleanup wrappers
Date: Mon, 22 Jul 2019 18:29:39 +0000
Message-ID: <65248.c513900735@nixpkgs.nixlore.dev>
In-Reply-To: <65248@nixpkgs.nixlore.dev>
References: <65248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65248#issuecomment-513900735
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In these cases there will be multiple wrappers.

For those cases, could we use `wrapProgram` manually? That seems like a better choice. Or, set `dontWrapQtApps` and include `qtWrapperArgs` into `gappsWrapperArgs`.
