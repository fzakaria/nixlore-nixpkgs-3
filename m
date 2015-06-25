From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Make mariadb conform to multiple-outputs
Date: Thu, 25 Jun 2015 17:05:37 +0000
Message-ID: <8494.c115325016@nixpkgs.nixlore.dev>
In-Reply-To: <8494@nixpkgs.nixlore.dev>
References: <8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8494#issuecomment-115325016
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was typically leaving libraries and other data that's _always_ needed in `$out`, because that's where `--prefix` is set, so unspecified things stay in there (to minimize potential for problems).

You're right that the structure is very similar for most packages; that's why the mentioned branch quite reliably splits stuff by auto-passing parameters to autotools-style configure, etc.
