From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc looking for zoneinfo files in the wrong place; failing silently
Date: Mon, 29 Jul 2019 10:27:23 +0000
Message-ID: <65415.c515937126@nixpkgs.nixlore.dev>
In-Reply-To: <65415@nixpkgs.nixlore.dev>
References: <65415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65415#issuecomment-515937126
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/usr/share/zoneinfo` does exist on CentOS and setting `TZDIR` to point to that does fix the problem - thanks!

But I prefer not to rely on impure environment variables to get the correct behaviour, so for the time being I will probably overlay glibc to get consistency.
