From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: no separate output for tkinter but build interpreter twice
Date: Mon, 17 Oct 2016 18:42:35 +0000
Message-ID: <19594.c254295768@nixpkgs.nixlore.dev>
In-Reply-To: <19594@nixpkgs.nixlore.dev>
References: <19594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19594#issuecomment-254295768
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, this appears to have fixed the Darwin stdenv bootstrap in staging, thanks! I'd probably leave pythonFull = python.withPackages (p: [ p.tkinter ]) definition in here just because it's likely to be in a lot of people's development environment definitions.

Actually, its not exactly the same as the previous `pythonFull`. If you want what we had before, you need `python.override { x11Support = true; };`. We could keep this one, but I prefer if we wouldn't use it in Nixpkgs.
