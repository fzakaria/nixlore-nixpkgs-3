From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf service: init
Date: Fri, 12 Jul 2019 16:13:59 +0000
Message-ID: <62955.c510945169@nixpkgs.nixlore.dev>
In-Reply-To: <62955@nixpkgs.nixlore.dev>
References: <62955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62955#issuecomment-510945169
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jameysharp @talyz Thank you both for your comments!

I've updated the patch. Instead of somehow forbidding resolvconf usage in `/etc/resolvconf.conf` or via symlinks I opted for complete removal of openresolv from system if resolvconf is not used. I feel this is the right fix for this problem, if something uses openresolv separately it's a bug.

I also moved resolvconf update to a systemd unit as per @jameysharp suggestion, it seems to work nicely!

A possible improvement would be to add support for pre-activation commands into stage-2 and split handling of host-provided `resolv.conf`s into resolvconf module too, but that's subject for future work.
