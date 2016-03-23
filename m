From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager: uses hardcoded path to ping
Date: Wed, 23 Mar 2016 14:54:01 +0000
Message-ID: <14103.c200380221@nixpkgs.nixlore.dev>
In-Reply-To: <14103@nixpkgs.nixlore.dev>
References: <14103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14103#issuecomment-200380221
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is, if it uses `exec*p` family of functions -- this should be checked. I also have another idea (copying from #14155) how to fix this properly: as what user does NM usually run? If it's root or someone with raw network packet privileges, we can just replace path to ping in Nix store because we don't need SUID bit. For me at least it runs as root.
