From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl doesn't work in nix-shell because of $SSL_CERT_FILE=/no-cert-file.crt default
Date: Tue, 08 Mar 2016 12:51:16 +0000
Message-ID: <13744.c193773315@nixpkgs.nixlore.dev>
In-Reply-To: <13744@nixpkgs.nixlore.dev>
References: <13744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13744#issuecomment-193773315
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a good workaround, since `nix-build` etc. and `nix-shell --pure` still behave as before (as they should) but `nix-shell` doesn't override `$SSL_CERT_FILE`.
Still it would be even better when this would work without setting `SSL_CERT_FILE`.
