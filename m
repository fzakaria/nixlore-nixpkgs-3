From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installer: Enable pulseaudio in all graphical iso's
Date: Wed, 30 Oct 2019 16:09:12 +0000
Message-ID: <56167.c547984579@nixpkgs.nixlore.dev>
In-Reply-To: <56167@nixpkgs.nixlore.dev>
References: <56167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56167#issuecomment-547984579
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hardware.pulseaudio.systemWide = true;` should _not_ be set in the graphical profile. There are only a handful of use cases where system-wide pulseaudio is a good idea and it's not a good default.

We just had a user on IRC thinking that they wanted to enable system-wide pulseaudio based on the contents of this file.
