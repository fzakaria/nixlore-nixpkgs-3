From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-root-data: init at 2017-06-16
Date: Fri, 16 Jun 2017 07:54:00 +0000
Message-ID: <26613.c308959457@nixpkgs.nixlore.dev>
In-Reply-To: <26613@nixpkgs.nixlore.dev>
References: <26613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26613#issuecomment-308959457
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need `root.ds`?

In theory, either DS or DNSKEY records are enough.  DNSKEYs are used in the end, but resolvers can simply retrieve current DNSKEY set from the public DNS and verify them via the DS records.
