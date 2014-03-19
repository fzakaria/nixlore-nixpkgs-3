From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] substitute: Preserve newlines at the end of file
Date: Wed, 19 Mar 2014 14:08:46 +0000
Message-ID: <1982.c38054075@nixpkgs.nixlore.dev>
In-Reply-To: <1982@nixpkgs.nixlore.dev>
References: <1982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1982#issuecomment-38054075
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I knew about sed, but to use it safely one needs to escape the input very carefully. I don't know how to do that simply (as escaping is just another round of running substitutions).

EDIT: I believed that's actually the reason why there is `substituteInPlace`, as it's much easier to use for plain substitution than sed (which is in stdenv as well).
