From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme/lego causes account rate limits
Date: Thu, 23 Apr 2020 14:03:56 +0000
Message-ID: <85861.c618412787@nixpkgs.nixlore.dev>
In-Reply-To: <85861@nixpkgs.nixlore.dev>
References: <85861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85861#issuecomment-618412787
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it indeed seems youre running into `certificate` ratelimits instead of account rate limits.

No, I'm running into accout rate limits (I've replaced the real domain name with example.com):

```
2020/04/23 14:24:12 Account hostmaster@example.com is not registered. Use 'run' to register a new account.
2020/04/23 14:24:12 [INFO] acme: Registering account for hostmaster@example.com
2020/04/23 14:24:13 Could not complete registration
        acme: error: 429 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-acct :: urn:ietf:params:acme:error:rateLimited :: Error creating new account :: too many registrations for this IP: see https://letsencrypt.org/docs/rate-limits/, url:
```
