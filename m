From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Tue, 12 Feb 2019 16:13:45 +0000
Message-ID: <45670.c462823239@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-462823239
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MasseGuillaume @tomberek certmgr doesn't actually verify that the certs already issued match the specs provided, see: https://github.com/cloudflare/certmgr/issues/48 .. Except the expiration date, AFAIK nothing of the actual certificate content is monitored, which, is just one of the reasons why an improved cfssl client is high on my wishlist. You can however force a re-issue by `rm`-ing the issued certs. certmgr will detect which certs are missing and execute a reissue.
