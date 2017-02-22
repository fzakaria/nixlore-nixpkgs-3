From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting new installation fails
Date: Wed, 22 Feb 2017 10:21:02 +0000
Message-ID: <23050.c281628183@nixpkgs.nixlore.dev>
In-Reply-To: <23050@nixpkgs.nixlore.dev>
References: <23050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23050#issuecomment-281628183
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the `nofail` suggestion worked, I was able to boot into generation 12 which worked as expected now.

But, I do not understand why `/boot` couldn't be mounted. I checked the logs and it complained that `/boot` was not empty... but it mounted anyways (which simply fails then).

Can I just delete the files in (unmounted) `/boot` and try to boot?

---

To understand things right: As long as `/boot` is not mounted, I'm unable to generate new system generations - am I right?
