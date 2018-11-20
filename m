From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Future of package updaters in Nixpkgs
Date: Tue, 20 Nov 2018 04:36:43 +0000
Message-ID: <50665.c440135204@nixpkgs.nixlore.dev>
In-Reply-To: <50665@nixpkgs.nixlore.dev>
References: <50665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50665#issuecomment-440135204
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the support.

I agree with everything @jtojnar says. Hopefully we can support all those features someday in nixpkgs-update.

> Do I understand correctly that nixpkgs-update tracks Repology, i.e. never allows us to notice and update before some other repo does?

Yes.  Technically, the only "backend" is an input file that has lines with the format `package-name old-version new-version`. When I run nixpkgs-update with r-ryantm, I always use an input file that I generate using information from Repology's API, and various PR/commit messages assume the input info came from Repology.

As for anything concrete we can do about this issue raised by @matthewbauer, I'd be fine with moving nixpkgs-update into the NixOS team, if people want it. Currently, @jtojnar is a co-maintainer of the nixpkgs-update repo, so if I get hit by a bus, it won't be totally unavailable.

I'm not aware of if there is a general licensing policy for projects under the NixOS team. Currently the nixpkgs-update repo is in the public domain.
