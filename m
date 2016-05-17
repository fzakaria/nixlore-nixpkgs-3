From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission service broke after 15.09 -> 16.03 upgrade
Date: Tue, 17 May 2016 12:29:59 +0000
Message-ID: <15361.c219702957@nixpkgs.nixlore.dev>
In-Reply-To: <15361@nixpkgs.nixlore.dev>
References: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361#issuecomment-219702957
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be some old state left in `/var/lib/transmission`? The service should auto-create the needed directories, so a test could be to complete remove /var/lib/transmission and see if the service works OK then. (Or instead of removing: `[sudo] mv /var/lib/transmission{,.bak}`.)

Hm... two days ago I updated a 15.09 machine to 16.03 that have had transmission running for a while... probably since somewhere in the 14.12 release cycle. And it still works; the webUI is up and I can download new torrents.

What is going on here?
