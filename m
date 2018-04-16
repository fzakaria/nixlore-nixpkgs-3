From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip did not check change in url
Date: Mon, 16 Apr 2018 20:47:12 +0000
Message-ID: <38984.c381743864@nixpkgs.nixlore.dev>
In-Reply-To: <38984@nixpkgs.nixlore.dev>
References: <38984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38984#issuecomment-381743864
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For fixed-output derivations, only `name` and the checksum affect the path (note that `fetchzip` uses "source" as the name by default), so you'd need to explicitly ask Nix to recompute/check the hash in cases where you already have an artefact matching the checksum in the Store.  It's a little counterintuitive that changing the url has no apparent effect, but it'd be very inconvenient to not be able to move the URL pointer or provide alternate locations without incurring rebuilds.
