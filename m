From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.1 -> 7.0.2
Date: Wed, 11 Apr 2018 08:16:25 +0000
Message-ID: <38690.c380367763@nixpkgs.nixlore.dev>
In-Reply-To: <38690@nixpkgs.nixlore.dev>
References: <38690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38690#issuecomment-380367763
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `pythonPackages.sip` to `pythonPath` solves this error, but then we get `apsw.SQLError: SQLError: no such module: fts4`.
According to [this comment](https://github.com/Tribler/tribler/issues/2608#issuecomment-259520865), we might need to build apsw with the `--enable-all-extensions` flag.
