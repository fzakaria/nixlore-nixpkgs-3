From: "mpcsh" <mpcsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Fri, 14 Jul 2017 01:01:33 +0000
Message-ID: <25610.c315241143@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#issuecomment-315241143
X-GitHub-Login: mpcsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cmacrae I'm interested in running the GUI app, and it requires the mountpoint to be `/keybase`, so I think it would be worth it to change the mountpoint to that. Also, the `keybase` service needs to have a `requires` and `after` - I think it should be `network-online.service` - because as it stands, even using `services.keybase.enable = true` and `services.kbfs.enable = true` in `configuration.nix` does nothing
