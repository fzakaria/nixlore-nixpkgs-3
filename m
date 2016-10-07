From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timedatectl status always reports UTC timezone
Date: Fri, 07 Oct 2016 23:32:18 +0000
Message-ID: <19339.c252384351@nixpkgs.nixlore.dev>
In-Reply-To: <19339@nixpkgs.nixlore.dev>
References: <19339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19339#issuecomment-252384351
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is because of this line: https://github.com/systemd/systemd/blob/master/src/basic/time-util.c#L1290

We can patch this to not check prefix, but `timezones` still wouldn't work. For discoverability of timezones we can add `tzdata` to `environment.systemPackages` and look for them in `/run/current-system/sw/share/zoneinfo` but I'm not sure this is a good idea.
