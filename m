From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: update 2.10.2 -> 2.11.1
Date: Thu, 09 Oct 2014 17:21:28 +0000
Message-ID: <4410.c58544842@nixpkgs.nixlore.dev>
In-Reply-To: <4410@nixpkgs.nixlore.dev>
References: <4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-58544842
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes, currently the 2.11 fontconfig seems to work with our 2.10 `/etc/`. It might be the least invasive way to go, until further incompatibilities appear. But I don't like the property that the binaries people have would suddenly break now and just eat CPU without displaying anything.

As a compromise, my WIP is designed in a way that the default config is in `${fontconfig}/etc` and only eventual changes to that can be put on some special path (like `/etc/fonts-nix` or even a versioned one; high-level description in #2050). I could integrate it with this and polish within the start of the next week, I believe.
