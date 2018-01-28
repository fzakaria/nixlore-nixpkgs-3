From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.0.6 -> 4.0.8 (fixes CVE-2017-15120)
Date: Sun, 28 Jan 2018 17:07:44 +0000
Message-ID: <32565.c361078342@nixpkgs.nixlore.dev>
In-Reply-To: <32565@nixpkgs.nixlore.dev>
References: <32565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32565#issuecomment-361078342
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out with this update recursor stopped resolving several names when DNSSEC is set to `validate` (the default in NixOS). For example `news.ycombinator.com` now "validates as bogus" and I get a SERVFAIL.This is an example [trace](https://gist.github.com/rnhmjoj/b9217398bd21af0eae084a20f4ddf7f5). I don't know much about how DNSSEC is supposed to work but this is problem.

cc @jpierre03 @vcunat that may know more about it
