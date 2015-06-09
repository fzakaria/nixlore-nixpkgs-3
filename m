From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Tue, 09 Jun 2015 19:08:40 +0000
Message-ID: <3594.c110466984@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-110466984
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense. `kde4` now gets its `kdelibs` from `kdeApps_stable` because that is where the KDE team releases updates. So, evaluating `kde4.kdelibs` requires first parsing all of `kdeApps_stable` (note: parsing, not evaluating). I think the best way forward here is to split up the expressions into individual files for optimum laziness, and we probably need to do the same for the other large package collections.
