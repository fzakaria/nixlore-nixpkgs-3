From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add EECDH+AESGCM and EDH+AESGCM SSL ciphers
Date: Tue, 03 Mar 2020 13:59:38 +0000
Message-ID: <80952.c593964115@nixpkgs.nixlore.dev>
In-Reply-To: <80952@nixpkgs.nixlore.dev>
References: <80952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80952#issuecomment-593964115
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also affects `qutebrowser` and thereby likely any `qtwebengine`-based system. https://www.ssllabs.com/ssltest/analyze.html marks TLS 1.2 as "not supported". Is it possible that what we are witnessing relates to browser efforts to deprecate old TLS versions, maybe deprecating ciphers which previously propped up our TLS 1.2 support? That would at least explain why bisecting doesn't help, if the regression stems from a client change rather than a server one.
