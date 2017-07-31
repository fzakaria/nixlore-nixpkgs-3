From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Mon, 31 Jul 2017 09:30:53 +0000
Message-ID: <27105.c319016569@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-319016569
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@regellosigkeitsaxiom Well, prior to this PR, the FQDN would be looked up in DNS, which would return an address other than 127.0.0.1, assuming the FQDN exists in DNS.

BTW, the `hostname` manpage says:
> Technically: The FQDN is the name gethostbyname(2) returns for the host name returned by gethostname(2).
There is no mention of 127.0.0.1 there.

Possibly relevant: https://bugzilla.redhat.com/show_bug.cgi?id=530343

In any case, let's not mess with hostname mappings in /etc/hosts since it will have unpredictable results.
