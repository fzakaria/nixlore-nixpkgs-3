From: "Witiko" <Witiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tex-gyre: init at ~2.005
Date: Fri, 16 Feb 2018 22:04:16 +0000
Message-ID: <35028.c366371707@nixpkgs.nixlore.dev>
In-Reply-To: <35028@nixpkgs.nixlore.dev>
References: <35028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35028#issuecomment-366371707
X-GitHub-Login: Witiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a difference between XeLaTeX and LuaLaTeX in how they handle OpenType font files. LuaTeX features its own font loader, whereas XeLaTeX defers to the system font loader (e.g. Fontconfig on Linux). Therefore, it is not enough for XeLaTeX to include the otf files in the TeX Live installation, the system font loader needs to be aware of these files as well.
