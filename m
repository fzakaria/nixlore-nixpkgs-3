From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Sun, 29 May 2016 10:55:13 +0000
Message-ID: <15562.c222354548@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-222354548
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I think this is ready to be merged. To summarize, this PR:
- Creates self-signed certificates before creating actual ACME certificates
- Makes sure nginx is started after the self-signed certificates are created
- Adds option `security.acme.preliminarySelfsigned` to turn off creating self-signed certificates
