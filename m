From: "kklas" <kklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Fri, 26 Feb 2016 13:19:58 +0000
Message-ID: <13447.c189269475@nixpkgs.nixlore.dev>
In-Reply-To: <13447@nixpkgs.nixlore.dev>
References: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447#issuecomment-189269475
X-GitHub-Login: kklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sorry, I mixed them up for a second.
But wouldn't `mdmon@.service` alse be started from initrd since it originally has `Before=initrd-switch-root.target` which I removed because we don't use it?

Also theres an oddity I noticed. When I boot up I have in I have two mdmon processes:
`├─init.scope`
`│ ├─  1 systemd`
`│ └─141 @nix/store/a5m9zxmdvf0hs6dg9j98d3nhw672ln5c-extra-utils/bin/mdmon md127`
`...`
 `├─system.slice`
 `│ ├─system-mdmon.slice`
 `│ │ └─mdmon@md127.service`
 `│ │   └─522 @nix/store/pkam1pax1b46n2bzn3axkd3zi158a7fn-mdadm-3.3.4/bin/mdmon --offroot --takeover md127`

 after five or so minutes the one under init.scope stops, and I'm left with just the one under system.slice. I don't know what to make of it - is this expected behavior or not? Maybe it's connected with not having systemd in initrd?
