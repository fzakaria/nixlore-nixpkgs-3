From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/all-firmware.nix: only include firware for the host platform
Date: Sun, 19 May 2019 20:11:13 +0000
Message-ID: <61716.r239253162@nixpkgs.nixlore.dev>
In-Reply-To: <61716@nixpkgs.nixlore.dev>
References: <61716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61716#pullrequestreview-239253162
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this is a bad idea. Firmware should be platform independent. If it’s not, it shouldn’t be in /lib/firmware. Especially using something with weird rules surrounding brokenness like platformMatch is not good.. Setting enableAllFirmware should give you all of the firmware we have, not some of the firmware.
