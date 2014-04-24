From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpc: name clash causes mutual exclusion in nix-env
Date: Thu, 24 Apr 2014 09:02:42 +0000
Message-ID: <2367.c41258245@nixpkgs.nixlore.dev>
In-Reply-To: <2367@nixpkgs.nixlore.dev>
References: <2367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2367#issuecomment-41258245
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cillianderoiste: the problem there is that you can't have both (explicitly) installed into one environment, as they share the name "mpc", and nix-env just replaces one with another.

I suggest we change the attribute and name of the library to "libmpc", as is common in distros (I checked Fedora, Debian, Arch).
