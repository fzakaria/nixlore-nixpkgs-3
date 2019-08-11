From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set TZ environment variable?
Date: Sun, 11 Aug 2019 07:47:15 +0000
Message-ID: <23053.c520207844@nixpkgs.nixlore.dev>
In-Reply-To: <23053@nixpkgs.nixlore.dev>
References: <23053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23053#issuecomment-520207844
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, glibc is not going to change that: a stat per localtime is required to keep the timezone info updated.
Setting TZ saves the extra syscalls but it's going to break that for some programs. It seems useful since changing timezones is not super common, on servers at least.
The PR needs rebasing and should be good.
