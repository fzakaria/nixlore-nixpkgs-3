From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd service: Move mutable configs to /var
Date: Fri, 18 Dec 2015 16:33:57 +0000
Message-ID: <11809.c165827848@nixpkgs.nixlore.dev>
In-Reply-To: <11809@nixpkgs.nixlore.dev>
References: <11809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11809#issuecomment-165827848
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Libvirt-clients usually connect to the libvirtd and can manage all of libvirtd's settings during runtime. Libvirtd then saves those settings into several .xml files that were in /etc before and now moved (as they are mutable) to /var.

Some examples are IP-ranges for DHCP-Servers or additional network interfaces for VMs.
