From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rework postfix module and package
Date: Tue, 12 Jan 2016 13:36:45 +0000
Message-ID: <12293.c170913514@nixpkgs.nixlore.dev>
In-Reply-To: <12293@nixpkgs.nixlore.dev>
References: <12293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12293#issuecomment-170913514
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove this commit:

> nixos/postfix: fix double TLS configuration

The TLS config isn't doubled. There is one for `smtp_*` and one for `smtpd_*` (notice the trailing `d`).

`smtp_*` is used when postfix acts as client (connects to a remote server)
`smtpd_*` is used when postfix acts as server (clients connect to postfix)

Without this TLS is broken.
