From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme/lego causes account rate limits
Date: Fri, 24 Apr 2020 09:12:14 +0000
Message-ID: <85861.c618898775@nixpkgs.nixlore.dev>
In-Reply-To: <85861@nixpkgs.nixlore.dev>
References: <85861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85861#issuecomment-618898775
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, thanks.

Additionally, a warning at the `acme.certs.<name>.email`-description [1] would be quite useful, since this would help users not to trigger the rate limit.

[1] e.g.: For each distinctive email-address, a separate account is registered at the ACME-server (e.g. let's encrypt). Note that ACME-servers usually have account rate limits (e.g. max. 10 per IP per 3 hours), so adding several acme-entries with different email-addresses may trigger those limits.
