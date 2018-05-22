From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Tue, 22 May 2018 18:35:57 +0000
Message-ID: <40932.c391096307@nixpkgs.nixlore.dev>
In-Reply-To: <40932@nixpkgs.nixlore.dev>
References: <40932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40932#issuecomment-391096307
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That comes at a price of not being able to refer to these options in `apply` function. It would show the same error message, but even if I do `builtins.tryEval (lib.hasAttr "sslCertificate" vhost)` it shows the error anyway.
