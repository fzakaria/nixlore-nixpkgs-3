From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] A (rough but working) way to restart systemd to activate config changes.
Date: Fri, 16 Feb 2018 13:02:42 +0000
Message-ID: <35036.c366229570@nixpkgs.nixlore.dev>
In-Reply-To: <35036@nixpkgs.nixlore.dev>
References: <35036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35036#issuecomment-366229570
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SystemD is not restarted and thus changed configuration is not applied upon
changes to configuration like this:

  systemd.extraConfig = ''
    RuntimeWatchdogSec=60
  '';

This commit implements a very simple and rough way of doing so. I'm open to
improvements, like: should we pay attention to more config files like the
journal? Should we refactor this in a way that predicts the reload instead of
looking at the result of the activation?

Unfortunately my Perl fu is very limited, so I'm open to suggestions but might
not be able to implement them ...
