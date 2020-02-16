From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siji: split output into out, bdf, otb
Date: Sun, 16 Feb 2020 01:03:13 +0000
Message-ID: <80220.c586657117@nixpkgs.nixlore.dev>
In-Reply-To: <80220@nixpkgs.nixlore.dev>
References: <80220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80220#issuecomment-586657117
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the .out outputs look very different:

It's intended that way: the .otb fonts must be put in a separate output to avoid conflicts with .pcf ones. Also it makes more sense to split the .bdf fonts because they are larger and not strictly necessary given a .pcf (even compressed) already exists. Regarding the path, `share/fonts/misc` seems to be the standard location to install fonts.
