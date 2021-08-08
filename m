From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Sun, 08 Aug 2021 17:04:39 +0000
Message-ID: <70177.c894826295@nixpkgs.nixlore.dev>
In-Reply-To: <70177@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#issuecomment-894826295
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest release of openmoji builds fine (haven't tried using the font) if you first pull in this patch for fixing the fontforge crash (and deal with the rebuilds this causes): https://github.com/fontforge/fontforge/commit/69e263b2aff29ad22f97f13935cfa97a1eabf207

Do we still want to bother with a source build @fgaz? If yes then I'd like to see the reimplemented script abandoned in favour of getting upstream's version working like the above comments mentioned, if possible. I believe at some point the build date gets inserted into the font too so this whole process doesn't even give reproducible results?

I'd be fine with repackaging their prebuilt versions to save everyone some headache & finally get this merged, it's just a font after all.
