From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Systemd Upgrade Patches
Date: Thu, 10 Apr 2014 15:14:09 +0000
Message-ID: <1985.c40097727@nixpkgs.nixlore.dev>
In-Reply-To: <1985@nixpkgs.nixlore.dev>
References: <1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1985#issuecomment-40097727
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appologies for the delete.

@edolstra No, this is more than just a header dependency from the looks of it. nspawn and networkd both leverage these constants when talking to the kernel. I don't think nspawn uses any of the constants defined in any of the newer headers, but the src/libsystemd/sd-rtnl/rtnl-types.c does as well as the networkd components.
