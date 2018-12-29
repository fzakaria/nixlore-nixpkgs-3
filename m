From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dpkg complains about rm missing from path
Date: Sat, 29 Dec 2018 00:08:23 +0000
Message-ID: <52987.c450445966@nixpkgs.nixlore.dev>
In-Reply-To: <52987@nixpkgs.nixlore.dev>
References: <52987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52987#issuecomment-450445966
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if the ```dpkg -i ./some_file.deb``` part worked as planned, the binary would be unlikely to work unless you use ```patchelf``` on it, so then we're back to "might as well do a proper derivation" territory...

> As this particular package is proprietary, I feared making a native package would be a problem.

We have lots of proprietary stuff in nixpkgs - that shouldn't be an issue. If the source .deb isn't publicly available on the internet for downloading, you can take a look at how making the source package available for the citrix receiver is handled in nixpkgs .
