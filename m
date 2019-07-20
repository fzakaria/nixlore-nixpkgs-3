From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unable to download: HTTP error 200 (curl error: Timeout was reached);
Date: Sat, 20 Jul 2019 15:38:36 +0000
Message-ID: <65015.c513477426@nixpkgs.nixlore.dev>
In-Reply-To: <65015@nixpkgs.nixlore.dev>
References: <65015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65015#issuecomment-513477426
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think [the older thread](https://discourse.nixos.org/t/the-nixos-cache-is-now-hosted-by-fastly/1061) did seem to indicate that IPv6 makes Fastly's issues more likely (or worse).

Killing all IPv6 seems an overkill... it's just a single name, so it should be perfectly enough e.g. to override one DNS record
```
cache.nixos.org.    CNAME    v2.shared.global.fastly.net.
```
EDIT: just for you, as people without these problems probably want to keep IPv6.
