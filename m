From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: init at 16.1
Date: Sun, 21 Jan 2018 19:35:34 +0000
Message-ID: <34093.c359273991@nixpkgs.nixlore.dev>
In-Reply-To: <34093@nixpkgs.nixlore.dev>
References: <34093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34093#issuecomment-359273991
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, eventually these packages should be phased out.
I already replaced it for `openmpi`. Then there are `corosync`, `samba`, and `ceph` left, which depend on it.
- `corosync` does not find `librdmacm` in the configure phase when compiled against `rdma-core`.
- `samba` compiles successfully with rdma-core.
- `ceph` is marked as broken.

I can open an issue with a listing once this PR is merged.
