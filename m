From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl breaks on kernel compilation
Date: Sat, 21 Mar 2020 11:35:22 +0000
Message-ID: <82951.c602031597@nixpkgs.nixlore.dev>
In-Reply-To: <82951@nixpkgs.nixlore.dev>
References: <82951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82951#issuecomment-602031597
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's not a crash, just a difficulty in generating the kernel config:
`NAME: VIRTIO_NET, ALTS: N/m/?, ANSWER: y` 
y is not a valid answer, most likely you need to set VIRTIO to `y` first, as VIRTIO_NET  `Depends on: NETDEVICES [=y] && NET_CORE [=y] && VIRTIO [=m]`
