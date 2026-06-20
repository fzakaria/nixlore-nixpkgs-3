From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Sat, 20 Jun 2026 20:06:29 +0000
Message-ID: <487497.c4759849634@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-4759849634
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260620200629.rfhtkB5y1th55_a8LqdBzli1_l9BjftxUcO88SCd_pc@z>

> cryptsetup doesn't truly need a compile-time dependency on systemd, it only needs to discover `${systemd}/lib/cryptsetup` at runtime.

That's exactly what I mean though. These are plugins. We should make this a system where the parts get compiled with a normal dependency graph and then get combined later according to the use case, because that's what plugins are for.
