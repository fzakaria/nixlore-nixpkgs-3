From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kill SSL_CERT_FILE (aka fix openssl/curl config)
Date: Tue, 02 Feb 2016 11:35:28 +0000
Message-ID: <12748.c178520677@nixpkgs.nixlore.dev>
In-Reply-To: <12748@nixpkgs.nixlore.dev>
References: <12748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12748#issuecomment-178520677
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are diverging needs for nix and NixOS. Plain Nix users want configurability through SSL_CERT_FILE, to use their system-wide trust sore.

NixOS users want their trust store to always default to "/etc/ssl/certs/ca-certificates.crt".

The easy solution, as the path "/etc/ssl/certs/ca-certificates.crt" is not going to change anytime soon, would be to export SSL_CERT_FILE in systemd.globalEnvironment.
However, you outlined that it grows the global store (see #8486).

This solution explores the complete removal of SSL_CERT_FILE, which is a bas idea for Nix users on other systems.

Maybe we need to support sane defaults _and_ SSL_CERT_FILE ?
