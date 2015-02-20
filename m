From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpd fails to install with a permission error
Date: Fri, 20 Feb 2015 09:40:12 +0000
Message-ID: <6470.c75211973@nixpkgs.nixlore.dev>
In-Reply-To: <6470@nixpkgs.nixlore.dev>
References: <6470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6470#issuecomment-75211973
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the problem, obviously, is that `ExecStartPre` is executed as `User`.
The proper way to do this is `tmpfiles.d`.
