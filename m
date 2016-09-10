From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.6 on Darwin doesn't build
Date: Sat, 10 Sep 2016 06:09:13 +0000
Message-ID: <18223.c246092677@nixpkgs.nixlore.dev>
In-Reply-To: <18223@nixpkgs.nixlore.dev>
References: <18223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18223#issuecomment-246092677
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I did some more digging and it looks like this may be an upstream [issue](https://github.com/golang/go/issues/14311) regarding the way Go interacts with the SSL_CERT_FILE environmental variable.

@mstone was trying to address an issue with Go regarding the crypto module in #10875, but his patch seems to resolve the build problems for Go 1.6 and 1.7 as well. 

His changes can be found at mstone@fc28879.
