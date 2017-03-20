From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spideroak GUI does not work in unstable
Date: Mon, 20 Mar 2017 20:52:39 +0000
Message-ID: <23960.c287894172@nixpkgs.nixlore.dev>
In-Reply-To: <23960@nixpkgs.nixlore.dev>
References: <23960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23960#issuecomment-287894172
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the package's approach is strange to me.  It installs private versions of libs that depend on libs not installed (e.g. freetype), and at the same time, some of the missing libs naturally depend on libs that are also installed privately (on zlib, for example). 

You can try such tweaks to find what will work now, but I'm afraid it's likely to remain fragile.
