From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: apply .link even when networkd is disabled
Date: Tue, 17 Mar 2020 09:56:29 +0000
Message-ID: <82310.c599980501@nixpkgs.nixlore.dev>
In-Reply-To: <82310@nixpkgs.nixlore.dev>
References: <82310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82310#issuecomment-599980501
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took unbreaking 20.03 channel as an opportunity to "bisect further".  Apparently the commit with `pkgs.lib` is triggering this (9cc7ab153cdf).

I still can't see what's the issue, but I assume the rest of the PR can be "safely" re-applied?  (to master first)
