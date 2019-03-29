From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot change system date
Date: Fri, 29 Mar 2019 21:48:15 +0000
Message-ID: <58555.c478160054@nixpkgs.nixlore.dev>
In-Reply-To: <58555@nixpkgs.nixlore.dev>
References: <58555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58555#issuecomment-478160054
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can read the history here: https://github.com/NixOS/systemd/pull/2

This wasn't really my idea.  Before my PR, the `timedatectl` executable wasn't even compiled---precisely because [some commands could change the system state](https://github.com/NixOS/nixos/issues/82#issuecomment-13174602).  I just wanted to run `timedatectl status`.  So I disabled the `set-time` etc. features because I didn't want to start a long discussion about whether these features should available or not.
