From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autoconf/m4 dependency error when using local nixpkgs
Date: Tue, 06 Nov 2018 03:10:53 +0000
Message-ID: <40782.c436116675@nixpkgs.nixlore.dev>
In-Reply-To: <40782@nixpkgs.nixlore.dev>
References: <40782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40782#issuecomment-436116675
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this too, it seems to be on `autoconf-2.64`. The latest `autoconf-2.69` doesn't have the problem.

If you open `nix-shell '<nixpkgs>' -A autoconf264`, it seems that `m4` is version `1.4.18`. Yet the configure script complains `GNU M4 1.4.6 or later is required; 1.4.13 is recommended`. Seems like a bad version check?
