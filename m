From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Sat, 13 Apr 2019 16:02:12 +0000
Message-ID: <21403.c482827518@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403#issuecomment-482827518
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like the idea of being able to define a partition table in Nix. However, this PR is quite huge and hard to get up-to-date. Overwhelming to for me (and probably others) to help out.

Could we somehow split this PR up?

Introducing packages can already be done. Would it make sense to have PRs for:

* `mpathconf`
* `pocketlint`
* `libbytesize`
* `volume_key`
* `libblockdev`

There are also quite a few patches in here. Would it make sense to propose those upstream already? In particular:

* `blivet`
* `libblockdevice`
* `parted`

We can then introduce `nixpart` as a separate package. Then introduce the NixOS options with tests.

If you think it's a good idea, defining which steps can be taken would be a good idea. After that it's easier to delegate where there is lack of time.
