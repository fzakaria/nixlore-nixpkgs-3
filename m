From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hylafaxplus
Date: Sat, 08 Sep 2018 12:38:41 +0000
Message-ID: <44496.c419639166@nixpkgs.nixlore.dev>
In-Reply-To: <44496@nixpkgs.nixlore.dev>
References: <44496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496#issuecomment-419639166
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When enabling hylafax (`services.hylafax.enable = true`) the service fails to start

Yes, one needs to define at least one modem. I'm wondering if it would be useful to permit starting HylaFAX without modems, but there is probably no use to this. With the latest version of the pull request, I added an assertion that complains about missing modems. Additionally, I added a note on the need to define modems in the description of the `config.services.hylafax.modems` option.

There is another option with a similar effect: `config.services.hylafax.userAccessFile` points to `/etc/hosts.hfaxd` by default. This file must exist and be accessible by the `uucp` user only. The admin may create it with a proper `config.environment.etc."hosts.hfaxd"` configuration. I added a corresponding note in the option description. I'm not sure if I can/should check this more thoroughly.

Finally, I changed the names of some supporting build scripts of the package to be more consistent.
