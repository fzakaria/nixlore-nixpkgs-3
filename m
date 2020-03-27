From: "cgevans" <cgevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: 2020.2 -> 2020.3
Date: Fri, 27 Mar 2020 23:36:38 +0000
Message-ID: <80721.c605357275@nixpkgs.nixlore.dev>
In-Reply-To: <80721@nixpkgs.nixlore.dev>
References: <80721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80721#issuecomment-605357275
X-GitHub-Login: cgevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In testing this, I found that, at least at the moment, downloads from mullvad.net are extremely slow.  If this isn't a one-time problem, would it make sense to use their github download instead (eg, `url = "https://github.com/mullvad/mullvadvpn-app/releases/download/${version}/MullvadVPN-${version}_amd64.deb";`)?  Since github is already used frequently in derivations, this seems less likely to fail/hang from connectivity problems.

However, other than that, I have tested this update and it is working for me (alongside pr #70762).
