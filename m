From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: users-groups.pl: Ignores skelDirectory
Date: Thu, 02 Jan 2020 19:08:55 +0000
Message-ID: <76657.c570309500@nixpkgs.nixlore.dev>
In-Reply-To: <76657@nixpkgs.nixlore.dev>
References: <76657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76657#issuecomment-570309500
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like pam_mkhomedir just runs when the user logs in and no home directory exists. To use this you would need to set `users.users.<user>.createHome = false`.

https://linux.die.net/man/8/pam_mkhomedir
