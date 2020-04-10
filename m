From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.09 upgrade may change network interface naming
Date: Fri, 10 Apr 2020 21:15:12 +0000
Message-ID: <71086.c612221056@nixpkgs.nixlore.dev>
In-Reply-To: <71086@nixpkgs.nixlore.dev>
References: <71086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71086#issuecomment-612221056
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, we got bitten by another interface rename (investigation kindly helped by @flokli):

https://gist.github.com/nh2/71854c40a1a1a7c15bc8a8105e854f88

We found that our older `4.14.89` kernel classified 1 of the 2 NICs of our HP server as `ONBOARD`, but the newer `5.4.27` kernel classified both as `ONBOARD`, resulting in the interface `enp2s0` newly being named `eno0`).
