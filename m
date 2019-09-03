From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kresd: support DNS-over-HTTPS
Date: Tue, 03 Sep 2019 12:17:46 +0000
Message-ID: <67829.c527433046@nixpkgs.nixlore.dev>
In-Reply-To: <67829@nixpkgs.nixlore.dev>
References: <67829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67829#issuecomment-527433046
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I see.  I had been thinking about adding a generic config scheme where you can uniformly use any kind (ATM there's `dns`, `dot`, `doh` and `webmgmt`), though maybe it would be nice to have some similarity with nixos configs for other servers.

Nitpick: DoH [as standardized](https://tools.ietf.org/html/rfc8484) uses old DNS wire-format inside, and kresd does not support this JSON (currently).

IIRC the only protocol "benefit" significantly discussed now is that DoH is more difficult to block... though there's a strife on whether that's actually good, and you'd get much of that effect by serving DoT on port 443 (simple config change).  A practical benefit is that some clients only support DoH, notably Firefox and Chrom*... which is basically the main reason there's a support in kresd, to decrease the push to use one of a handful of huge DNS providers. (Though I'm very much in favor of system-wide and not per-app DNS.)
