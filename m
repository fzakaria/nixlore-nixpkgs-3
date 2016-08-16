From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unifi controller fixes
Date: Tue, 16 Aug 2016 21:03:53 +0000
Message-ID: <17782.c240238213@nixpkgs.nixlore.dev>
In-Reply-To: <17782@nixpkgs.nixlore.dev>
References: <17782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17782#issuecomment-240238213
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some similar amendments in `nixos/modules/services/networking/mfi.nix`. It looks like I forgot to copy them to unifi. We should try to keep the files in lockstep as much as possible.

Notably, I had to `|| true` the chown/chmod to prevent errors on the bind-mounted dirs, but then I was doing so recursively. I don't remember whether recursion is absolutely appropriate.
