From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: Check syntax also at build time
Date: Fri, 23 Feb 2018 13:42:05 +0000
Message-ID: <35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35395
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/24664 added config file syntax checking using `nginx -t` in `preStart` of the systemd unit.

In https://github.com/NixOS/nixpkgs/pull/24664#issuecomment-366448476 @volth suggested to check it also at nix-evaluation time, thus failing even earlier. An [example](https://github.com/NixOS/nixpkgs/pull/32062) was provided for how to do it for Varnish, we'd have to do the same for nginx.

I think this is a great idea; this issue tracks doing that.

CC users from the other issue: @Mic92 @domenkozar @joachifm @volth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35395
