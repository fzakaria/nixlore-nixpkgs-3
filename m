From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: 1.15.4 -> 1.16.3
Date: Sun, 13 Oct 2019 17:49:34 +0000
Message-ID: <70905.c541440352@nixpkgs.nixlore.dev>
In-Reply-To: <70905@nixpkgs.nixlore.dev>
References: <70905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70905#issuecomment-541440352
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like something changed with respect to how the kubelet looks itself up -- it now tries to look up the unqualified hostname which fails, because the nodename is FQDN. Maybe we changed something in the hostname infrastructure in NixOS. Investigating.
