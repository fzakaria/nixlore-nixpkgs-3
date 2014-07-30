From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: Change the way we check btrfs filesystems
Date: Wed, 30 Jul 2014 18:36:51 +0000
Message-ID: <2566.c50660069@nixpkgs.nixlore.dev>
In-Reply-To: <2566@nixpkgs.nixlore.dev>
References: <2566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2566#issuecomment-50660069
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory this is unecessary at all because btrfs should be able to detect and fix problems at mount time. However, there is no problem running `btrfs check` as it is simply a read only check. In order to perform repairs you actually need to run `btrfs check --repair`.
