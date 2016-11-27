From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3: newer git rev, build extra binaries
Date: Sun, 27 Nov 2016 14:44:55 +0000
Message-ID: <20724.c263126101@nixpkgs.nixlore.dev>
In-Reply-To: <20724@nixpkgs.nixlore.dev>
References: <20724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20724#issuecomment-263126101
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought `nix-env` did though? Like it complains about a collision when trying to replace `6.0` with `unstable-2016-11-16`, whereas if I were to use `6.0.1` it would perform an upgrade without errors. Additionally, I cannot `nix-env -e f3` without providing the version suffix, if the version is non-numeric.

... I looked through the nix source and I'm pretty sure starting the first version component (delimited by `.` and `-`) with a non-numeric value is a mistake. I've amended this commit with what is a better version, in case you care to replace the commit. Sorry for the hassle.
