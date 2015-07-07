From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] linux/stdenv: Fixups to accomodate boostrap-tools changes and ssl in fetchurl
Date: Tue, 07 Jul 2015 17:42:42 +0000
Message-ID: <8082.c119279968@nixpkgs.nixlore.dev>
In-Reply-To: <8082@nixpkgs.nixlore.dev>
References: <8082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8082#issuecomment-119279968
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For end users yes this is true, but if developers use the workflow of
changing the package version / invalidating the hash + use nix-build to
tell them the new hash they won't be using ssl since they are relying on
fetchurl. As someone who is guilty of almost always doing this I think it
should at least have ssl verification behind it.

On Tue, Jul 7, 2015, 06:28 Eelco Dolstra notifications@github.com wrote:

> I don't really see the point of this. I mean, the hash is verified by Nix,
> so what's wrong with using --insecure?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8082#issuecomment-119202508.
