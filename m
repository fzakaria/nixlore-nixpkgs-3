From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add EECDH+AESGCM and EDH+AESGCM SSL ciphers
Date: Mon, 24 Feb 2020 12:53:05 +0000
Message-ID: <80952.c590304848@nixpkgs.nixlore.dev>
In-Reply-To: <80952@nixpkgs.nixlore.dev>
References: <80952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80952#issuecomment-590304848
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz @nh2 What was the justification for removing chacha20 ciphers in? https://github.com/NixOS/nixpkgs/commit/de8008a1b182ea2eb1740f8ca2aa2f7e3f37b5e1

It seems like either a change was accidentally added to the git commit, or a sneak modification of the cipher list, because neither the commit message nor the PR mentioned this.

We should perhaps discuss what the cipher list should be, and then document the choices made (what ciphers are excluded, which ones are included) in the description for `sslCiphers`.

In my eyes, there's *no* reason to *exclude* ECDHE-ECDSA-CHACHA20-POLY1305 and ECDHE-RSA-CHACHA20-POLY1305 to the cipher list.
