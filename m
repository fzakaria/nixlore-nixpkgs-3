From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/angie-api: skip the stale_dns_cache gixy check
Date: Sat, 02 Jan 2027 16:56:19 +0000
Message-ID: <610391.c8311894099@nixpkgs.nixlore.dev>
In-Reply-To: <610391@nixpkgs.nixlore.dev>
References: <610391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610391#issuecomment-8311894099
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixup for the gixy lint error in the #603468 nixpkgs-review (`angie.tests.angie-api`): gixy 0.13.1 reports `stale_dns_cache` on the test's own `upstream backend-http` hostname, so the test now skips that check. With this applied `nix-build -A angie.passthru.tests.angie-api` passes on master and on top of 1.12.8 (8.72 s). cc @pbsds

Assisted-by: Hermes Agent (deepseek-v4.1-flash)
