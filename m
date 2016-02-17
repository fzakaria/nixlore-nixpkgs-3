From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl sources cannot be downloaded
Date: Wed, 17 Feb 2016 07:48:51 +0000
Message-ID: <12816.c185083205@nixpkgs.nixlore.dev>
In-Reply-To: <12816@nixpkgs.nixlore.dev>
References: <12816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12816#issuecomment-185083205
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, strange. ATM it seems `pkgconfig` does not need to use `fetchurlBoot` and suffer from this problem. This was changed in d7490117, maybe in preparation for supporting https in `fetchurlBoot`, but ATM `curl` doesn't use `pkgconfig`.

BTW, I don't consider these issues any hard blockers, as they can be easily worked around. Still, we should solve them. Let me add a http-only mirror for now.
