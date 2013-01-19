From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinc: A VPN daemon with full mesh routing.
Date: Sat, 19 Jan 2013 21:54:19 +0000
Message-ID: <269.c12461861@nixpkgs.nixlore.dev>
In-Reply-To: <269@nixpkgs.nixlore.dev>
References: <269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269#issuecomment-12461861
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a way to test, sort of nix-env query with the --xml --meta options lists licences.

The trouble is, it doesn't list licences that are specified using lib.licenses.  If you 'grep -R lib.licenses nixpkgs', and look at the metadata listed by nix-env, you'll see that none of those packages have licences listed.  (It does, however, check that stdenv.lib.licenses.gpl2Plus at least exists.)

I decided to use lib.licenses anyway, since lots of packages do that, but I can change it if you prefer.
