From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Mon, 10 Jul 2017 07:48:41 +0000
Message-ID: <27105.c314031140@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-314031140
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems clear that having the same IP on multiple lines is bad.

I don't know these UNIX* details well, but do you have any idea why `hostname` and `domainname` is configured separately/independently of localhost's fully-qualified DNS name?  IMHO it feels messy when those differ.  If there's no good use case, perhaps we could link their configs in nixos, at least as defaults...
