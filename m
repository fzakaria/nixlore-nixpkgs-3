From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: Do not overwrite existing config files
Date: Sun, 13 Dec 2015 20:18:05 +0000
Message-ID: <11658.c164294688@nixpkgs.nixlore.dev>
In-Reply-To: <11658@nixpkgs.nixlore.dev>
References: <11658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11658#issuecomment-164294688
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`virtualisation.libvirtd.extraConfig` only allows to append additional config to libvirtd.conf but the cp command is overwriting far more. E.g. it copies the default .xml files to libvirt/qemu/networks/. This results in a running dnsmasq dhcp server (which was the initial problem that caused me to investigate).
