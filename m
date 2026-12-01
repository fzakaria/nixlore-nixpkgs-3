From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: remove
Date: Tue, 01 Dec 2026 06:52:47 +0000
Message-ID: <595497.c7303387295@nixpkgs.nixlore.dev>
In-Reply-To: <595497@nixpkgs.nixlore.dev>
References: <595497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595497#issuecomment-7303387295
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201065247.-TKG2ljR8SggbsO24YmHVi9EDs7nH8axdZAtEEjEUBY@z>

I don't use Clash Verge Rev anymore either, so I won't be taking over the nixpkgs package or the NixOS module.

On Linux, I think Clash Verge Rev's TUN design is needlessly complicated compared to v2rayN's. v2rayN starts the proxy core with `sudo` on demand, while Clash Verge Rev expects a separate privileged service when the GUI runs as a normal user. The upstream install and repair workflow for that service is a poor fit for declarative NixOS packaging.

That said, repackaging the official `.deb` for the GUI and unprivileged Sidecar mode still looks feasible. I might do that in my NUR, without trying to replace the existing Service Mode or TUN integration.
