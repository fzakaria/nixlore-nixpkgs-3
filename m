From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: remove 99-main.network
Date: Wed, 23 Oct 2019 11:51:05 +0000
Message-ID: <71790.c545406313@nixpkgs.nixlore.dev>
In-Reply-To: <71790@nixpkgs.nixlore.dev>
References: <71790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71790#issuecomment-545406313
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `virtual` test had never worked. I just added the `useNetworkd = networkd` in the `useDHCP` change, previously the test was always run with scripted network. Like this it's at least explicit that it needs fixing, this is not necessary for this PR. The rest of the networkd tests worked previously, so should still work with this change.
