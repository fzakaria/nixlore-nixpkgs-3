From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postfix: Server certificate is used as client certificate too
Date: Wed, 27 May 2020 12:30:05 +0000
Message-ID: <88817.c634627451@nixpkgs.nixlore.dev>
In-Reply-To: <88817@nixpkgs.nixlore.dev>
References: <88817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88817#issuecomment-634627451
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I currently working on a fix. The plan was to deprecate `sslCACert`, `sslCert` and `sslKey` and introduce something like `tlsServerCACert`, `tlsClientCACert` and so on.
_But this takes some time since I'm not fluent with nix yet._

In addition I saw that postfix does not configure a trust store by default. Which prevent tls certification validation on server to server mail delivery.
I guess the best default configuration would be to trust the system trust store and enable opportunistic tls communication for server to server communication. Otherwise we promote the unencrypted smtp communication which should die asap.
