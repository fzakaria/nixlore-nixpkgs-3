From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libguestfs: 1.56.2 -> 1.60.1, libguestfs-appliance: 1.56.0 -> 1.61.7, guestfs-tools: 1.52.3 -> 1.56.1
Date: Tue, 22 Dec 2026 16:51:27 +0000
Message-ID: <603203.c7959559865@nixpkgs.nixlore.dev>
In-Reply-To: <603203@nixpkgs.nixlore.dev>
References: <603203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603203#issuecomment-7959559865
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222165127.l0HE1TxTZPr5TybbcWHA81madgjKf_ouZ1F1RcWaWlI@z>

it seems like since 1.60, the default hypervisor (usually qemu-system-...) is not configurable at compile time anymore, and only looked up in PATH. i added a fix for this to the commit that updates libguestfs. that commit also fixes an existing bug where libguestfs relies on qemu-img being in PATH.

i also added QEMU to the path of virt-builder and virt-sparsify, which call qemu-img directly and not only through libguestfs.

would appreciate another test run @lukts30 :)
