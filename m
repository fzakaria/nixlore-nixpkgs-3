From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timesyncd times out while waiting from server response
Date: Tue, 05 Jun 2018 08:42:31 +0000
Message-ID: <23708.c394630140@nixpkgs.nixlore.dev>
In-Reply-To: <23708@nixpkgs.nixlore.dev>
References: <23708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23708#issuecomment-394630140
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I had this problem with the AWS time sync server in the docs (used in Nixos AWS image) but it only happened on some machines. I can't work out what was different between the machines it worked on and those it didn't but I added `networking.timeServers = [ "1.amazon.pool.ntp.org" "2.amazon.pool.ntp.org" "3.amazon.pool.ntp.org" ];` and everything started working properly.
