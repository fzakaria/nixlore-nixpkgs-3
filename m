From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Mon, 15 May 2023 19:01:11 +0000
Message-ID: <83474.c1548403416@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-1548403416
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the acme test suite uses rfc2136 for DNS-01 validation and [the manual covers](https://nixos.org/manual/nixos/stable/index.html#module-security-acme-config-dns) configuring it too. Potentially you could set up an rfc2136-capable DNS server within NixOS to do what acme-dns achieves, and in the same fashion (CNAME delegation).

If there was still interest in an acme-dns-like solution, we could just write a manual section on how to configure a minimal bind to do the job.
