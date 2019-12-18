From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/acme: switch to lego and support DNS challenge
Date: Wed, 18 Dec 2019 16:57:11 +0000
Message-ID: <63613.c567119690@nixpkgs.nixlore.dev>
In-Reply-To: <63613@nixpkgs.nixlore.dev>
References: <63613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63613#issuecomment-567119690
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Over the weekend I deployed a new web host which now serves 28 different domains. 1 of them is using wildcard LE certs, the other 27 are using HTTP-01 challenge. I had to make a few changes to the Lego based cert service to achieve this:
- Shared `.lego` state directory for all certs (to avoid accounts rate limit)
- Add a config option to specify where the state directory is
- Add `--http` flag to lego when using http based validation
- Avoid looking up DNS specific settings (credentials file) when DNS-01 is not being used

This summary is just a TL;DR, I will open a PR very soon to merge this in to nixpkgs. I'm eager to do so since this is in production now. I have 2 things to do:
- Merge with the standard `security.acme.certs` (I created `security.acme.legoCerts` so I could override things)
- Test a migration of a cert from old acme to lego to see what happens and where the incompatibilities are.
