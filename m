From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS root pool import in initrd slow - 2 min 25 secs
Date: Fri, 20 Jul 2018 19:07:40 +0000
Message-ID: <43797.c406699372@nixpkgs.nixlore.dev>
In-Reply-To: <43797@nixpkgs.nixlore.dev>
References: <43797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43797#issuecomment-406699372
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be the linux kernel fixes to early boot entropy. It takes a while for any entropy to be collected without user input, and previously kernel would just give out very low quality entropy.

Try moving mouse around and clicking some keys to see if that makes your distro boot faster.

See https://bugs.chromium.org/p/project-zero/issues/detail?id=1559
