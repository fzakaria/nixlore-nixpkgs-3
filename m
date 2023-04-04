From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Tue, 04 Apr 2023 08:59:48 +0000
Message-ID: <8247.c1495603330@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-1495603330
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One particular example is `fetchgit` setting `GIT_SSL_CAINFO` and requiring `NIX_GIT_SSL_CAINFO` to override it, instead of `NIX_SSL_CERT_FILE` (if I understand it correctly, there's a comment that mentions `NIX_SSL_CERT_FILE` but it implies both need to be set).
