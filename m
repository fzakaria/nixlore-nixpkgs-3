From: "sterfield" <sterfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Thu, 13 Sep 2018 18:50:04 +0000
Message-ID: <46607.c421112819@nixpkgs.nixlore.dev>
In-Reply-To: <46607@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#issuecomment-421112819
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has to be tested, but from my point of view:
- a `sickbeard` user is created along with the service
- you declare `sickbeard` as member of your `storage` group
- you declare your mountpoint with the `storage` group

and that should be it.

One additional option we could create is a list of group user `sickbeard` belongs to. By default, we keep `nogroup` but if the user add some groups, then we add `sickbeard` to those groups.
