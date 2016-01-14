From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall blocks internal libvirtd packets
Date: Thu, 14 Jan 2016 12:34:44 +0000
Message-ID: <9067.c171632596@nixpkgs.nixlore.dev>
In-Reply-To: <9067@nixpkgs.nixlore.dev>
References: <9067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9067#issuecomment-171632596
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in #10101, the kernel exposes reverse path checking per interface via sysctl. What we currently have is a netfilter rule that applies to all interface, I think we should make it a per-interface configuration via the sysctl option.
