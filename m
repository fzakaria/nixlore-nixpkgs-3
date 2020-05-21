From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram: make zstd the default
Date: Thu, 21 May 2020 18:33:08 +0000
Message-ID: <87917.c632271378@nixpkgs.nixlore.dev>
In-Reply-To: <87917@nixpkgs.nixlore.dev>
References: <87917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87917#issuecomment-632271378
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks! Changing default algorithm can make upgrade painful for those on unstable channel and having low RAM, as it requires to unload zram devices to normal swap and recreate them. 
But I don't see easy way to fix that.

So let's consider this "one-time" disturbance, which can be fixed by reboot.
