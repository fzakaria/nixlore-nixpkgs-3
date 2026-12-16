From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 16 Dec 2026 23:23:06 +0000
Message-ID: <552103.c7789085288@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7789085288
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To sum up the current state of my provision-driven Enterprise setup - i need the following 2 workarounds right now:
- I need to move the `reconcile` of `DnsServer` in my generated plan after `Tenant`:
  - broken order: `Enterprise`, `Http`, `MtaSts`, `DnsServer`, `Tenant`, `AcmeProvider`, …
  - working order: `Enterprise`, `Http`, `MtaSts`, `Tenant`, `AcmeProvider`, `DnsServer`, …
- use `Value`-based secrets by replacing placeholders in the token with values from credentials (see previous comment)

Everything else seems to work so far.

Next stop: trying to make it a real "whitelabel" multi-domain setup, where each tenant only sees their own domain for auth, webmail, etc. and the primary/default domain basically stays "invisible".
