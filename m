From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix build
Date: Tue, 28 Feb 2017 11:56:46 +0000
Message-ID: <23258.c283020427@nixpkgs.nixlore.dev>
In-Reply-To: <23258@nixpkgs.nixlore.dev>
References: <23258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23258#issuecomment-283020427
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kdeWrapper` is only for KDE programs, but you do need `wrapQtProgram` from `makeQtWrapper`. Qt uses plugins extensively; if your program isn't wrapped so that Qt can find them, it will fall back to searching the environment for them.
