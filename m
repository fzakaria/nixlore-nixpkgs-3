From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE help pages broken
Date: Wed, 03 Oct 2018 03:10:49 +0000
Message-ID: <23201.c426498024@nixpkgs.nixlore.dev>
In-Reply-To: <23201@nixpkgs.nixlore.dev>
References: <23201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23201#issuecomment-426498024
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, on 18.03 too, when I press F1 on dolphin I get a webpage that opens in firefox, not the KDE Help Center? Maybe it's because I don't actually use all of KDE and just did `nix-shell -p dolphin` for the test, the same reason for which [khelpcenter doesn't execute here](https://github.com/NixOS/nixpkgs/issues/47698).

Anyway, it looks like this is still happening, and I'll be able to do little to help… maybe if you try to figure out where in your store is the file like OP's `/run/current-system/sw/share/doc/HTML/en//dolphin/index.docbook`, and look for whether there's anything weird in it / whether another docbook parser is able to handle it?
