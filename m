From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert firmware-linux-nonfree to fix broken Ath10k/QCA9377 wlan adapters [18.09]
Date: Fri, 04 Jan 2019 18:37:08 +0000
Message-ID: <52645.c451529712@nixpkgs.nixlore.dev>
In-Reply-To: <52645@nixpkgs.nixlore.dev>
References: <52645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52645#issuecomment-451529712
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to only downgrade your firmware, but keep the other updates?

I can work around this by keeping a local copy of nixpkgs. But I don't know enough about firmware loading on linux to figure out how to fix this.
Currently a stable version of NixOS broke hardware compatibility, so the responsible commits should be reverted.
If that reintroduces an issue (apparently with amdgpu?) then we need to figure out another solution for that one. From what I've read on #52430 that seems to have been caused by a kernel update, which probably should be reverted, so we can get back to a version that has no software in a completely broken status.

Then we can go about actually fixing the issues as the current state basically means that stable is broken.
