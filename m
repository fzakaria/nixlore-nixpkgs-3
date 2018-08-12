From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up libpostal
Date: Sun, 12 Aug 2018 00:06:05 +0000
Message-ID: <38024.c412309410@nixpkgs.nixlore.dev>
In-Reply-To: <38024@nixpkgs.nixlore.dev>
References: <38024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38024#issuecomment-412309410
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c figured it out, wasn't using the right C function. In regards to the data, ran `./libpostal_data download all datadir` and then tar'd it and hosted it somewhere that won't be changed and fetched it separately with nix. Then passed path of fetched data dir to C function that takes a data dir.
