From: "x42" <x42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Tue, 24 Nov 2015 13:21:30 +0000
Message-ID: <11079.c159265497@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-159265497
X-GitHub-Login: x42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij  there are no paths to contol sockets and binaries compiled into the jack-clients.
Those are all abstracted by libjack and libjackserver (runtime loaded)

This all sounds like jack1 setup is not correct (maybe missing permissions in /dev/shm or something like this). if it were a  ABI compatibility issue the jack client would not even start (missing symbol, missing library).  

"cannot connect to jack" is a most likley setup error in the jack1 package on the distribution that you're using.
