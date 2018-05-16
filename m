From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/statsd: refactor test
Date: Wed, 16 May 2018 07:54:04 +0000
Message-ID: <40554.r120523185@nixpkgs.nixlore.dev>
In-Reply-To: <40554@nixpkgs.nixlore.dev>
References: <40554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40554#pullrequestreview-120523185
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The netcat options are not yet correct. Sorry I missed some things before (we recently switched master from `openbsd-netcat` to a version bundled with `libressl`, which has slightly different options and behaves differently, and I checked locally with the old version).

If everything is correct, the test should finish quickly without extra waits. At least it does on my local machine...
