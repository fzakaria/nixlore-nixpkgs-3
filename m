From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Wed, 28 Nov 2018 22:28:37 +0000
Message-ID: <40706.c442629491@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-442629491
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be that you are mixing QTs in your build environment and your OS environment. Qt doens't want to be mixed with other Qts; it loads plenty of plugins per process and the path to many of them come through OS common vars (QTPLUGINPATH or similar).
