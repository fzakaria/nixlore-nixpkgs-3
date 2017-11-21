From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: deny networkmanager from managing the ve-* and vb-* NICs
Date: Tue, 21 Nov 2017 12:50:06 +0000
Message-ID: <31888.c346017010@nixpkgs.nixlore.dev>
In-Reply-To: <31888@nixpkgs.nixlore.dev>
References: <31888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31888#issuecomment-346017010
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using udev rules would have the advantage that nework-manager doesn't have to be restarted when you change `networking.networkmanager.unmanaged`.

Shouldn't `networking.networkmanager.unmanaged` be implemented using udev rules instead of putting `unmanaged-devices=...` in `NetworkManager.conf`?
