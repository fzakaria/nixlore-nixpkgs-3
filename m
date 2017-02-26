From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Start new systemd services explicitly?
Date: Sun, 26 Feb 2017 18:18:16 +0000
Message-ID: <23221.c282575273@nixpkgs.nixlore.dev>
In-Reply-To: <23221@nixpkgs.nixlore.dev>
References: <23221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23221#issuecomment-282575273
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Staring at this, I'm growing more convinced to do what @fpletz says and replace all the `unitsToStart` logic with `systemctl start --noblock default.target`. I think the behavior would be roughly the same (i.e., it won't start hibernate.target and friends, or anything with `RefuseManualStart`), but my scenario will work better and there will be less code to maintain.

The main downside I can see is that we lose the `"starting the following units:"` message. We'd retain `"the following new units were started:"` though, so it doesn't seem too bad.

Any objections?

Edit: I guess we'd also need to keep some `unitsToStart` logic to support this use case: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl#L406-L408
Edit 2: I think I should leave the `unitsToStart` logic for services, but take it out for targets, and then leave that to `default.target`.
