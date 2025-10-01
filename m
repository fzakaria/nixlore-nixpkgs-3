From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postfix: Server certificate is used as client certificate too
Date: Wed, 01 Oct 2025 15:49:26 +0000
Message-ID: <88817.c3357050120@nixpkgs.nixlore.dev>
In-Reply-To: <88817@nixpkgs.nixlore.dev>
References: <88817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88817#issuecomment-3357050120
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually stumbled over a mail server that was failing the TLS handshake precisely because my postfix was offering a client certificate. The mail server used stalwart as software.

Noting this here before people want to change the default back.

Fixed by https://github.com/NixOS/nixpkgs/pull/413427
