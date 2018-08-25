From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sat, 25 Aug 2018 22:07:06 +0000
Message-ID: <39329.c415999577@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-415999577
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could go a step further and dump our old non-standard `80-net-setup-link.rules` in favor of the standard systemd udev rule, which uses an udev builtin to rename interfaces to predictable names based on the `net.ifnames` kernel parameter. Then `usePredictableInterfaceNames` becomes essentially an alias for that kernel parameter. But this will make it difficult to support the previous behavior for older configs, so I think we should do that maybe in 19.03 when everyone has had a chance to update their configs.
