From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.6 on Darwin doesn't build
Date: Sat, 10 Sep 2016 03:55:12 +0000
Message-ID: <18223.c246086801@nixpkgs.nixlore.dev>
In-Reply-To: <18223@nixpkgs.nixlore.dev>
References: <18223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18223#issuecomment-246086801
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be the same issue affecting the 1.7 build referenced in #18067.

I don't understand the Go build process that well, but it looks like the issue is that it isn't able to pass the test for the crypto/x509 package as shown in this portion:

FAIL    crypto/x509 0.188s

Looking at the stack trace with my limited understanding of Go it looks like the test is invoking a function (FetchPEMRoots) written in C using a foreign function interface which then fails, causing the test to fail. I would be interested in what the issue is, but I don't know enough Go to troubleshoot this.
