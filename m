From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add support for INI generator
Date: Fri, 22 Nov 2019 12:57:28 +0000
Message-ID: <73872.c557521777@nixpkgs.nixlore.dev>
In-Reply-To: <73872@nixpkgs.nixlore.dev>
References: <73872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73872#issuecomment-557521777
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about the already existing configurations using `extraConfig`? This is a breaking change.

I'm of the opinion you should change the `default` to `null` and add a `warning` that `extraConfig` has been deprecated, the user should switch to `config` and leave that around for a release or two before entirely removing.

> Great question. Is the default value always overwritten, and not merged? If yes, I can define a set with default values and merge it with user config on write.

Yes, overwritten. If you want merge behavior (which you probably do) you can set the defaults you wish in the `config` section of the module.
