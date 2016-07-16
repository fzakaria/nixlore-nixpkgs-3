From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice build is broken (test failure)
Date: Sat, 16 Jul 2016 10:30:30 +0000
Message-ID: <16991.c233124125@nixpkgs.nixlore.dev>
In-Reply-To: <16991@nixpkgs.nixlore.dev>
References: <16991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16991#issuecomment-233124125
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c: Yes, you are correct: the fontconfig revert is sufficient. I tried to locally revert it (1e53d4a7776acbf61f42c094c103652c8068ad64) on top of the _parent_ of your fix (cde541236a076519ed83fd3b7ba1231779b84f93). And the build passes.

So, is your fix actually hiding real bugs then? The fontconfig change caused a "real bug" on my system, https://github.com/NixOS/nixpkgs/issues/16978 ("Font looks different + really bad kerning"), due to old state in /etc/fonts.
