From: "csingley" <csingley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/modules/services/misc/nzbget: systemd unit PreStart fixes nzbget.conf paths broken by upgrade / garbage collection cycle
Date: Mon, 23 Oct 2017 14:21:53 +0000
Message-ID: <30144.c338675065@nixpkgs.nixlore.dev>
In-Reply-To: <30144@nixpkgs.nixlore.dev>
References: <30144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30144#issuecomment-338675065
X-GitHub-Login: csingley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the latest commit on this PR is somewhat more polite.  Instead of summarily overwriting the config file, it just checks the paths in the config file; if they're broken it overrides them with paths to the currently-installed nzbget derivation.
