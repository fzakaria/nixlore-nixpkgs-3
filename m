From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amazon-init: add ec2.userData option to copy config only once (closes #41826)
Date: Sat, 26 Jan 2019 15:58:17 +0000
Message-ID: <52945.r196792784@nixpkgs.nixlore.dev>
In-Reply-To: <52945@nixpkgs.nixlore.dev>
References: <52945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52945#pullrequestreview-196792784
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The nonce file location should be below some nix hierarchy. I.e. a descendant of `/nix` or `/etc/nixos` to reduce clashing with third party software that would also use `/root/.initialized`. 

Additionally the nonce file should have some text that points at this code with the reason described in the file.
