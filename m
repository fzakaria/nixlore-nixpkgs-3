From: "LutzCle" <LutzCle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Wed, 08 Apr 2020 19:14:43 +0000
Message-ID: <82920.c611140979@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-611140979
X-GitHub-Login: LutzCle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ArdaXi Thanks, you are right. After manually setting `authentication = "internal_plain" in `/etc/prosody/prosody.cfg.lua`, adding a user and logging in works.

However, I also found the reason why it wasn't set in the first place. Literally copying betaboon's configuration results in the `extraConfig` options being appended to the `extraConfig` options set in the `jitsi-meet.nix` from this pull-request. Prosody then seems to select the first `authentication` option in the config file, which was `authentication = "anonymous"` for me.

For me, this is not the expected behavior. In this particular case, I would expect an override of `extraConfig` instead of an append. Is there an easy way to achieve that?
