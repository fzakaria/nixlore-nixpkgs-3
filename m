From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM fails to start
Date: Fri, 05 Jun 2015 22:29:02 +0000
Message-ID: <8143.c109464449@nixpkgs.nixlore.dev>
In-Reply-To: <8143@nixpkgs.nixlore.dev>
References: <8143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8143#issuecomment-109464449
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have proper user and home created by NixOS, but maybe there's a permissions problem or something else...

On a hunch I checked the permissions on `/var/lib/sddm`, and its ownership was `sddm:nogroup` rather than `sddm:sddm`. So, I deleted that directory and rebuilt my configuration. Now SDDM works! It looks like we should check the permissions on the user's `$HOME` when `createHome = true`.

@srhb Can you check if `/var/lib/sddm` exists and what its permissions are on your system?
