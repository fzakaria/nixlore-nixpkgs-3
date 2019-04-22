From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: add SSL_CERT_FILE
Date: Mon, 22 Apr 2019 09:08:33 +0000
Message-ID: <48317.c485371059@nixpkgs.nixlore.dev>
In-Reply-To: <48317@nixpkgs.nixlore.dev>
References: <48317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48317#issuecomment-485371059
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to miss this one (well, I can't remember now anyway).  We stumbled into this now due to Darwin, and I implemented a slightly different patch (before noticing this PR):
 - (only) `NIX_` variable is used, just as we now add it for openssl (that also rules out the question of upstreaming, I believe)
 - it replaces the default trust store instead of adding another one (just as our openssl patch does)

Let me (tentatively) close in favor of https://github.com/NixOS/nixpkgs/pull/58611
