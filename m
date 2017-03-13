From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: get source via https instead of plain http
Date: Mon, 13 Mar 2017 13:20:39 +0000
Message-ID: <23840.c286104619@nixpkgs.nixlore.dev>
In-Reply-To: <23840@nixpkgs.nixlore.dev>
References: <23840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23840#issuecomment-286104619
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI, I don't think we verify certificates on any of our fetches. Your change won't hurt anything, but I wanted to make sure you understood the implications. The main argument is that we already check the hash we download so are less paranoid about malicious remotes.

The bigger potential concern is eavesdropping/MITM, which the Nix community has largely ignored/discounted so far. Not checking certificates could allow someone to watch what you're downloading, but it seems a bit less concerning in this sort of case, when the IP you hit strongly suggests what you're doing on it.
