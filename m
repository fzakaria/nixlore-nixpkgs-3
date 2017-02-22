From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set TZ environment variable?
Date: Wed, 22 Feb 2017 13:45:28 +0000
Message-ID: <23053.c281672972@nixpkgs.nixlore.dev>
In-Reply-To: <23053@nixpkgs.nixlore.dev>
References: <23053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23053#issuecomment-281672972
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: Is there any disadvantage to setting `TZ=:/etc/localtime`, which is what the article suggests, as long as it can be overridden?

Note that we would not be setting `TZ` to be a specific time zone, so we would not be reintroducing the issue that led to the removal of the definition of `TZ` in NixOS, we would simply define `TZ` to be what glibc already considers to be the default:

> In the GNU C Library, the default time zone is like the specification ‘TZ=:/etc/localtime’ 

... except that we would set it explicitly, to prevent glibc from calling the stat() syscall every time some program calls localtime().

I could probably submit a PR myself but I'm not sure how to set this as a default for all systemd services?
