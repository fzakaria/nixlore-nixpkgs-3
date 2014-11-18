From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `nix.proxy` does not also export a basic `no_proxy` env variable?
Date: Tue, 18 Nov 2014 15:39:29 +0000
Message-ID: <5021.c63489772@nixpkgs.nixlore.dev>
In-Reply-To: <5021@nixpkgs.nixlore.dev>
References: <5021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5021#issuecomment-63489772
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a richer set of proxy.\* options will help NixOS installs with a static network config, but mobile devices will require a more sophisticated solution. 

After spending a long timing talking to the linux people at work, the best ways that I can think of are:
- have local software use a local proxy chain. Use a dbus interface (fed from pacrunner or connman, or whatever) to determine the next upstream step (external proxy, cache, real internet, tor, etc)
- same as above, but with a transparent proxy
- fix applications to use dbus to query the system about proxies, maybe using a special /bin/sh that sets the *_proxy
