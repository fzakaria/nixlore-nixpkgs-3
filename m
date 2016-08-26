From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cron does not execute /etc/crontab
Date: Fri, 26 Aug 2016 18:39:12 +0000
Message-ID: <15373.c242817173@nixpkgs.nixlore.dev>
In-Reply-To: <15373@nixpkgs.nixlore.dev>
References: <15373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15373#issuecomment-242817173
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if i had to guess you hit same problem with cron i did. cron isnt on the write path.  I did an echo ${PATH} on my cli and copied that into my cron file as PATH=result of my echo and it started to function correctly.
