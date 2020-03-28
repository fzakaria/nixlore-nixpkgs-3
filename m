From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: don't leave vde1.ctl around
Date: Sat, 28 Mar 2020 22:35:25 +0000
Message-ID: <83598.r383355446@nixpkgs.nixlore.dev>
In-Reply-To: <83598@nixpkgs.nixlore.dev>
References: <83598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83598#pullrequestreview-383355446
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you update nixos/lib/qemu-flags.nix:12 to set the permissions of the vde socket, so we can get rid of the directory? There's a `mode=octalmode` parameter:
