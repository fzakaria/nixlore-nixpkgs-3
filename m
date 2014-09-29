From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vulnerable to CVE-2014-7186
Date: Mon, 29 Sep 2014 18:56:50 +0000
Message-ID: <4299.c57210242@nixpkgs.nixlore.dev>
In-Reply-To: <4299@nixpkgs.nixlore.dev>
References: <4299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4299#issuecomment-57210242
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@user318: our scripts in nixpkgs can assume that stdenv's sh is bash. IIRC it's even documented that it's safe to assume, and on some places we do use bash-specific features.

To attempt such conversions, we should be sure that dash is more secure in general, which I don't know. IIRC the main motivation for their conversion to dash was speed of service startup scripts (which should be in our case mostly just systemd unit files, no scripts).
