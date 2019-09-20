From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt4 deprecation tracking issue
Date: Fri, 20 Sep 2019 19:35:20 +0000
Message-ID: <33248.c533683136@nixpkgs.nixlore.dev>
In-Reply-To: <33248@nixpkgs.nixlore.dev>
References: <33248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33248#issuecomment-533683136
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - `acoustid-fingerprinter` seems needs to be dropped. It has only very simple GUI util that does only one thing. Upsteam stopped at 2017. After that Acoustid experimented by developing new GUI tool in Go. Seems like they are abandoned these both projects.
  CLI util is `fpcalc` provided by `chromaprint` package.
  MusicBrainz Pickard is Qt5 now, and it includes the mass Acoustid fingerprinting functionality, relying on `chromaprint`. Mass fingerprinting is also easily done through `fpcalc`, this is how I do it.
  @ehmry, you can drop it, or I can drop it.
