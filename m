From: "Nukama" <Nukama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change default timezone to UTC.
Date: Mon, 15 Dec 2014 01:00:01 +0000
Message-ID: <5332.c66938671@nixpkgs.nixlore.dev>
In-Reply-To: <5332@nixpkgs.nixlore.dev>
References: <5332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5332#issuecomment-66938671
X-GitHub-Login: Nukama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only should it be in the release notes, but the nixos-generate-config should be patched, to include a timezone configuration in the generated configuration.nix. And hopefully an installer can choose from a list of timezones.

A default timezone of CET with DST [0] isn't useful (only for a subset of people on earth, and I'm one of them). 
But UTC is a basis for civil time and corresponds to your local timezone, be it CET (UTC+1) with DST (UTC+2) , 北京时间 (UTC+8), 日本標準時 (UTC+9),  IST (UTC+5:30) and the list goes on [1].
NTP also use UTC. [2]

If most NixOS users are residing in CET then let nixos-generate-config output the time.timezone setting with CET. 
But if the timezone is not set, let it default to UTC.

[0] https://en.wikipedia.org/wiki/Daylight_saving_time
[1] https://en.wikipedia.org/wiki/List_of_tz_database_time_zones
[2] https://en.wikipedia.org/wiki/Network_Time_Protocol
