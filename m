From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service recommendedTlsSettings leads to B grade on SSL test
Date: Thu, 31 Jan 2019 23:05:29 +0000
Message-ID: <28493.c459541116@nixpkgs.nixlore.dev>
In-Reply-To: <28493@nixpkgs.nixlore.dev>
References: <28493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28493#issuecomment-459541116
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, looking at my servers with these settings ([example](https://www.ssllabs.com/ssltest/analyze.html?d=ipv2.de&s=159.69.80.153)), this seems solved by the fact that DHE suites are now off by default. 

While this does not really address what was discussed here, it means that the actual issue of `recommendedTlsSettings` leading to a B was solved.
