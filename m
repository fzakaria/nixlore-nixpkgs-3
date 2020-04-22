From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.10.0 -> 2.0.0
Date: Wed, 22 Apr 2020 17:25:31 +0000
Message-ID: <85700.c617918983@nixpkgs.nixlore.dev>
In-Reply-To: <85700@nixpkgs.nixlore.dev>
References: <85700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85700#issuecomment-617918983
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would it be acceptable to merge a PATH wrapper with some compromises?

The only compromise I can imagine is to put nothing by default in the PATH of the wrapper. Because both texlive users and tectonic users won't want any of the other tex distro downloaded to their closure if they don't use them. And, nothing makes either distro more "mainline" to make it the "default" we should almost enforce on users.

Even then, I can hardly imagine anyone using this wrapping feature via an override, as most users of texlab already have a tex distro installed and texlab is smart enough to detect the executables already available. Hence that wouldn't bring users any benefit, especially considering the small cost of having a new derivation and a new `pname` etc.
