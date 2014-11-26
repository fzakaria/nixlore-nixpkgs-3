From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: don't enable Infinality unconditionally
Date: Wed, 26 Nov 2014 20:34:18 +0000
Message-ID: <5140.c64706845@nixpkgs.nixlore.dev>
In-Reply-To: <5140@nixpkgs.nixlore.dev>
References: <5140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5140#issuecomment-64706845
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, since the Infinality Fontconfig "patch" is just some extra config files, there's no reason to include them in our `fontconfig` attribute at all! They just need to be `<include>`-d in the user's Fontconfig settings. So, removing the Infinality bits from Fontconfig completely will let us change them at will later without causing mass rebuilds! We can add them as a separate attribute later.

FWIW, I have a NixOS module in my private config for managing Infinality settings, and the old version of the config we have now works fine.
