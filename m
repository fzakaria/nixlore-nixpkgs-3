From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split boost into multiple packages
Date: Wed, 22 Feb 2023 20:19:08 +0000
Message-ID: <45462.c1440745049@nixpkgs.nixlore.dev>
In-Reply-To: <45462@nixpkgs.nixlore.dev>
References: <45462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45462#issuecomment-1440745049
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to see this tackled at some point. Given this:

> IIRC it's even possible to build them separately.

I wonder if it might even be better to adopt a structure similar to what's been done with `cudaPackages`, so have like `boostPackages.boost_chrono`, `boostPackages.boost_coroutine`, and so on. This would also provide a natural structure for versioning the boost scope as a singular unit— just set `boostPackages = boost177Packages`, same as Python, and you're away to the races.
