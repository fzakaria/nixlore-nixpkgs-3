From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap: 4r8p3 -> 4r8p10
Date: Wed, 11 Apr 2018 12:54:14 +0000
Message-ID: <38754.c380441220@nixpkgs.nixlore.dev>
In-Reply-To: <38754@nixpkgs.nixlore.dev>
References: <38754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38754#issuecomment-380441220
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted the default to keeping all packages. I also added `gap-minimal` that does remove the packages and made `hydraPlatforms` dependent on weather the packages are kept or not.

This way other packages can depend on `gap-minimal` (as long as they don't need additional packages) while end-users can install the regular `gap` (without any surprises).
