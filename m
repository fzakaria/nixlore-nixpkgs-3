From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brltty: initrd support; optional bluetooth/python/tcl
Date: Tue, 15 Dec 2026 05:56:39 +0000
Message-ID: <544358.c7725201316@nixpkgs.nixlore.dev>
In-Reply-To: <544358@nixpkgs.nixlore.dev>
References: <544358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544358#issuecomment-7725201316
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retested on real hardware (ALVA 544 Satellite, USB, behind a hub), with this PR on top of nixos-26.11.

- Emergency shell: works. After a forced root-mount failure, the display showed the initrd emergency shell, root password prompt included.
- Normal boot: no slowdown. The initrd took 2.27 s with the PR vs ~2.1–2.3 s without. Here the display enumerates after switch-root (~2.9 s vs ~2.6 s, because of the hub), so the booted system's BRLTTY picks it up as usual.
