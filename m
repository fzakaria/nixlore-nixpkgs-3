From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Mon, 11 May 2020 13:14:18 +0000
Message-ID: <87268.c626694043@nixpkgs.nixlore.dev>
In-Reply-To: <87268@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#issuecomment-626694043
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least the `/etc/[nixos-]containers` migration should be possible to do independent of `stateVersion`, and fix #77925, should it?

I agree migrating container root directories in `/var/lib/containers` is scary, and indeed shouldn't be done automatically (as it contains all data inside these containers too).

But I'm also not a fan of keeping users upgrading from an older NixOS with state in `/var/lib/containers` indefinitely - we might run into hard-to-debug issues with other container software if things are still left in `/var/lib/containers`.

I'm not sure what's the best approach there, but feel like the first part (new configuration files) should be less problematic and handled first.
