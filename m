From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_zerotierone:_can_no_longer_reach_cloud_based_VM_after_19.03?= =?utf-8?q?=E2=86=9219.09_update?=
Date: Thu, 09 Jan 2020 22:57:06 +0000
Message-ID: <71955.c572795147@nixpkgs.nixlore.dev>
In-Reply-To: <71955@nixpkgs.nixlore.dev>
References: <71955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71955#issuecomment-572795147
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz @Dbone29  I may have fixed the underlying issue here: https://github.com/NixOS/nixpkgs/pull/77405

It turns out that the MAC address was being changed by systemd after it was set by zerotier. You can compare the MAC address shown via "ip link" with what it should be on [my.zerotier.com](https://my.zerotier.com/)
