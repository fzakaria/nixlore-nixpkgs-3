From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Full support for CHICKEN eggs in Nix
Date: Tue, 28 Oct 2014 11:17:16 +0000
Message-ID: <4682.c60740569@nixpkgs.nixlore.dev>
In-Reply-To: <4682@nixpkgs.nixlore.dev>
References: <4682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4682#issuecomment-60740569
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there are multiple eggs which have native dependencies. You can specify those with the following syntax in the input file:

```
some-egg
(webkit (foreign-dependencies pkgs.pkgconfig pkgs.webkit))
some-other-egg
```
