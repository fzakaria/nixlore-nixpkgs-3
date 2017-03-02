From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift continuously fails
Date: Thu, 02 Mar 2017 15:33:56 +0000
Message-ID: <23363.c283686495@nixpkgs.nixlore.dev>
In-Reply-To: <23363@nixpkgs.nixlore.dev>
References: <23363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23363#issuecomment-283686495
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

redshift is already a user service and there is no `graphical.target` for those:
```
$ systemctl --user list-units --type target
UNIT           LOAD   ACTIVE SUB    DESCRIPTION                                                                                          
basic.target   loaded active active Basic System                                                                                         
default.target loaded active active Default                                                                                              
paths.target   loaded active active Paths                                                                                                
sockets.target loaded active active Sockets                                                                                              
timers.target  loaded active active Timers 
```
Currently all the these services are implemented like this: `default.target` and `Restart=always`. I don't think there is any other way.
