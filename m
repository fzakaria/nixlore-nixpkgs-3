From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixing per interface TCP firewall rules with global UDP rules fails
Date: Sun, 18 Nov 2018 19:31:40 +0000
Message-ID: <47580.c439718971@nixpkgs.nixlore.dev>
In-Reply-To: <47580@nixpkgs.nixlore.dev>
References: <47580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47580#issuecomment-439718971
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just surprised by a similar case, which locked me out of my server. I specified `22` only as a global option, not per interface.

Imo if global options are ruled inactive by interface specific options, evaluating a NixOS config with both global options and interface specific options present should fail.
