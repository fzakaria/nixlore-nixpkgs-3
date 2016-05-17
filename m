From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission service broke after 15.09 -> 16.03 upgrade
Date: Tue, 17 May 2016 11:55:17 +0000
Message-ID: <15361.c219696047@nixpkgs.nixlore.dev>
In-Reply-To: <15361@nixpkgs.nixlore.dev>
References: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361#issuecomment-219696047
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me too.
After upgrading to 16.03, there was some issues with transmission.
I reowned directories to the same (!) users/groups (there were proper access permissions, but...) and it began to work! But transmission service was running _under_root_...
Now (after upgrading today) it doesn't.
systemctl status says that there was not enough wmem_max and rmem_max.
I manually sysctl'ed this parameters, status seems to be almost OK
(i don't know what is  Port Forwarding State changed from "Starting" to "???"), but it doesn't work.
Maybe it worth to add another issue...
BTW — it runs manually (transmission-daemon -f).
