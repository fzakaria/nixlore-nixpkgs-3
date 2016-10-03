From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: workaround CVE-2016-2779
Date: Mon, 03 Oct 2016 20:50:20 +0000
Message-ID: <19175.c251222801@nixpkgs.nixlore.dev>
In-Reply-To: <19175@nixpkgs.nixlore.dev>
References: <19175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19175#issuecomment-251222801
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 that could explain the mismatch. `fetchpatch` does some stuff to the patch that might change its hash, but for fixed outputs Nix will happily return an existing output that matches the hash provided. So if you started out with `nix-prefetch-url` and then switched to `fetchpatch` you might never notice the difference.
