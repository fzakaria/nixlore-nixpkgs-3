From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_gui broken at run-time: Could not find the Qt platform plugin "xcb" in ""
Date: Wed, 07 Aug 2019 09:52:15 +0000
Message-ID: <66259.c519027225@nixpkgs.nixlore.dev>
In-Reply-To: <66259@nixpkgs.nixlore.dev>
References: <66259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66259#issuecomment-519027225
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to #65399 cc @MarcWeber . Fix is probably to just replace `stdenv.mkDerivation` by an explicitly imported  `mkDerivation`.
