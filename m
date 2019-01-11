From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zoneminder: init at 1.32.3 and add NixOS module
Date: Fri, 11 Jan 2019 15:53:17 +0000
Message-ID: <53495.c453562418@nixpkgs.nixlore.dev>
In-Reply-To: <53495@nixpkgs.nixlore.dev>
References: <53495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53495#issuecomment-453562418
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to sucessfully run this on a Raspberry Pi 3 on aarch64. However there were some issues I ran into:

1. I had to disable the tests/checks for the `perlPackages.SysCPU` packages as they seems to fail on aarch64. @volth I think perl packages are not run on hydra for `aarch64`, do you know why?

2. I had to figure out how to configure MySQL/MariaDB first as the service doesn't automatically configure the database. @peterhoeg This might be a nice enhancement.
