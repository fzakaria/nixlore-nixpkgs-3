From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Thu, 31 May 2018 17:50:46 +0000
Message-ID: <41242.c393617645@nixpkgs.nixlore.dev>
In-Reply-To: <41242@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#issuecomment-393617645
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to go with the prebuilt version. The reasons are:

1. The pre-built version includes more modules than the we one I got from the source code (most notably, [Find|Install]-Package (note: for installation to work, current user scope should be used: `Install-Package -Scope CurrentUser <PackageName>`)
2. The pre-built version is faster at startup:

Pre-built:
```
$ time ./result/bin/pwsh -c Get-Uptime


Days              : 4
Hours             : 2
Minutes           : 43
Seconds           : 12
Milliseconds      : 0
Ticks             : 3553920000000
TotalDays         : 4.11333333333333
TotalHours        : 98.72
TotalMinutes      : 5923.2
TotalSeconds      : 355392
TotalMilliseconds : 355392000



0.45user 0.06system 0:00.43elapsed 117%CPU (0avgtext+0avgdata 92684maxresident)k
```
Built:
```
 $ time ./result/bin/pwsh -c Get-Uptime


Days              : 4
Hours             : 2
Minutes           : 43
Seconds           : 0
Milliseconds      : 0
Ticks             : 3553800000000
TotalDays         : 4.11319444444444
TotalHours        : 98.7166666666667
TotalMinutes      : 5923
TotalSeconds      : 355380
TotalMilliseconds : 355380000



1.37user 0.17system 0:01.26elapsed 121%CPU (0avgtext+0avgdata 88052maxresident)k
```
