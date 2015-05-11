From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 7.8.0 -> 7.9.0
Date: Mon, 11 May 2015 05:34:09 +0000
Message-ID: <7801.c100770434@nixpkgs.nixlore.dev>
In-Reply-To: <7801@nixpkgs.nixlore.dev>
References: <7801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7801#issuecomment-100770434
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The QT5 interface still has some minor bugs that need to be fixed, they will probably be fixed by the next 8.0.0 release(such as can't disable/enable steams individually).  The biggest issue is the Rakefile doesn't install the icons and desktop entries when wxwidgets is disabled(this was probably originally a way to detect if the GUI was enabled).  I would consider this to be a transitional release so I have added support for both and the necessary fixes so that once everything works we can disable or remove wxwidgets.
