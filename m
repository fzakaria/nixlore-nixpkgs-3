From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: no separate output for tkinter but build interpreter twice
Date: Sun, 16 Oct 2016 22:02:41 +0000
Message-ID: <19594.c254078337@nixpkgs.nixlore.dev>
In-Reply-To: <19594@nixpkgs.nixlore.dev>
References: <19594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19594#issuecomment-254078337
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this appears to have fixed the Darwin stdenv bootstrap in staging, thanks! I'd probably leave `pythonFull = python.withPackages (p: [ p.tkinter ])` definition in here just because it's likely to be in a lot of people's development environment definitions.

I'd also be okay with merging this ASAP because staging is broken right now 😄
