From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux module handling: support kernels without modules
Date: Fri, 06 Apr 2018 08:46:38 +0000
Message-ID: <38470.c379189342@nixpkgs.nixlore.dev>
In-Reply-To: <38470@nixpkgs.nixlore.dev>
References: <38470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38470#issuecomment-379189342
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto that was my first thought as well. Sadly, that by itself does solve the whole problem, for two reasons
 - The directory inside of it is still missing from the input. We need that directory to determine the kernel version.
 - For `rootModules = []`, you still need a special case, because you can't determine the kernel version.

The first one may be resolved by ensuring that the directory is always present, but the second one leads me to think that the solution in this PR is a bit more flexible.
