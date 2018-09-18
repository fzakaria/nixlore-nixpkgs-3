From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: /etc/os-release is too large
Date: Tue, 18 Sep 2018 11:00:12 +0000
Message-ID: <46527.c422349868@nixpkgs.nixlore.dev>
In-Reply-To: <46527@nixpkgs.nixlore.dev>
References: <46527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46527#issuecomment-422349868
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rawtaz I didn't review the openvm-tools closely enough to say but after a quick glance it appears that the source file you linked can use the output of lsb_release to identify the distro.

https://github.com/vmware/open-vm-tools/blob/3a0205478e242bd672356d4eab6272d3b901fe6e/open-vm-tools/lib/misc/hostinfoPosix.c#L1132

I wondered if adding a quick substitution in the source code to ${pkgs.lsb-release}/bin/lsb_release for /usr/bin/lsb_release might be enough to identify the distro.
