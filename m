From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration dies on line 326
Date: Wed, 07 Oct 2015 10:14:29 +0000
Message-ID: <10261.c146141443@nixpkgs.nixlore.dev>
In-Reply-To: <10261@nixpkgs.nixlore.dev>
References: <10261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10261#issuecomment-146141443
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I do `realpath /proc/1/exe` as root after getting the error, I indeed get `realpath: '/proc/1/exe': No such file or directory`, but when I verify this with `ls /proc/1/exe`, exe will be listed, so it should exist. I am currently working around it by just commenting out the lines that define $prevSystemd and $newSystemd and hardcode $restartSystemd to be 1, since always restarting should not cause any problems. Which works, but of course, it is no real solution.
