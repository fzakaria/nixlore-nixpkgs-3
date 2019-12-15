From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.python27Packages.Babel tests fail with unicode error
Date: Sun, 15 Dec 2019 04:29:11 +0000
Message-ID: <74904.c565776990@nixpkgs.nixlore.dev>
In-Reply-To: <74904@nixpkgs.nixlore.dev>
References: <74904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74904#issuecomment-565776990
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue might come from the fact that Python 3 defaults to `C.UTF-8`, whereas Python 2 to `en_US.UTF-8` or something. See https://github.com/NixOS/nixpkgs/issues/20192#issuecomment-303365077

Dropping `glibcLocales` and setting the locale to `C.UTF-8` for Python 2 might fix it.
