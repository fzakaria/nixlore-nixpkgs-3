From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2: os-prober not installed
Date: Mon, 16 Apr 2018 12:50:39 +0000
Message-ID: <26377.c381588002@nixpkgs.nixlore.dev>
In-Reply-To: <26377@nixpkgs.nixlore.dev>
References: <26377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26377#issuecomment-381588002
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose this happens only on nixos-install to a brand new partition. Indeed I don't see where `/var/lib` ever gets created. We definitely should fix this by creating it with the correct permissions at some point, based on https://github.com/systemd/systemd/blob/f6e64b78ccab6554f7c5f04daffaa9f30b2ccb20/tmpfiles.d/var.conf.m4
