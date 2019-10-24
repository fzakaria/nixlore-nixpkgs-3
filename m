From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong merging of kernel "optional" setting
Date: Thu, 24 Oct 2019 12:45:00 +0000
Message-ID: <71803.c545900397@nixpkgs.nixlore.dev>
In-Reply-To: <71803@nixpkgs.nixlore.dev>
References: <71803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71803#issuecomment-545900397
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixing this or some other fixes I have makes kernel compilation fail
because the config asks for a module but ends up with a yes (the value for
INET_TCP_DIAG is not requested thus it gets set to the default of INET_DIAG,
which is 'y').

```
config INET_TCP_DIAG
	depends on INET_DIAG
	def_tristate INET_DIAG

```
