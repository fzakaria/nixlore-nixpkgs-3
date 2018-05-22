From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Tue, 22 May 2018 18:32:19 +0000
Message-ID: <40932.c391095187@nixpkgs.nixlore.dev>
In-Reply-To: <40932@nixpkgs.nixlore.dev>
References: <40932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40932#issuecomment-391095187
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One drawback is a confusing error message when the user enables SSL but doesn't set the certificate paths. Most users wouldn't understand what's wrong here:
```
error: cannot coerce null to a string, at /home/uli/nixpkgs/nixos/modules/services/web-servers/nginx/default.nix:217:35
```
Before this PR, the message was much clearer:
```
error: The option `services.nginx.virtualHosts.0.my.test.sslCertificate' is used but not defined.
```
