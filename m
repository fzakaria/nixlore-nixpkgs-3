From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.3.0 -> 1.3.1
Date: Sat, 08 Feb 2020 17:51:24 +0000
Message-ID: <79384.c583760272@nixpkgs.nixlore.dev>
In-Reply-To: <79384@nixpkgs.nixlore.dev>
References: <79384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79384#issuecomment-583760272
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Story of this package was such:

TL;DR
They have different tarballs on GitHub and on the official site.

Some files/data included only into official site tarball, so the mutual decision with them then was not to have the same tarball, but for Nix to fetch the tarball from the official site. If I remember correctly, they have their own internal elaborate versioning system, that also had been changed a couple of times, and that versioning system files are included into site tarball, but absent from GitHub tarball, so the compilation of the latter falls with an error due to absence of that version information.
