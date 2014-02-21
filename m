From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Chrome's libpdf and pepper flash binary plugins
Date: Fri, 21 Feb 2014 18:17:07 +0000
Message-ID: <1798.c35757432@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798#issuecomment-35757432
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig Thanks, I will implement all of your review comments.

The only one I might disagree is about the generation of sources.nix. Indeed there are debian packages for the beta and dev versions, e.g.:

https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-unstable/google-chrome-unstable_34.0.1847.3-1_amd64.deb

IMHO the versions of these deb files should be kept in sync with the versions for the Chromium sources. 

Otherwise you risk having compatibility or security problems if, for example, someone upgrades the Chromium sources but doesn't upgrade the plugins. This may result in you having security flaws in the plugins (which are quite common in pepperflash) but still think you are safe because you are running the latest Chromium build.

I agree with you that the bash script is looking way too complicated, and it goes a bit beyond my comfort level in bash scripting. I could try writing a simpler script in python and add it to nixpkgs, if you want. I'm not quite familiar with other scripting languages, though...
