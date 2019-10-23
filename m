From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: remove 99-main.network
Date: Wed, 23 Oct 2019 10:05:34 +0000
Message-ID: <71790.r305774081@nixpkgs.nixlore.dev>
In-Reply-To: <71790@nixpkgs.nixlore.dev>
References: <71790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71790#pullrequestreview-305774081
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

:+1: in principle, but `networking.nameservers` will also cease to work. You might want to add that to the release notes.

Also, shouldn't we add assertions to make the use of these options eval errors like `networking.useDHCP` instead of silently disregarding them?
