From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Fri, 13 Sep 2019 04:41:12 +0000
Message-ID: <65069.c531095341@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-531095341
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I update `mtest.sh` according to suggestions, There are some progress

- Both trace are now exit with 0 but there is nothing print out of the printer

```
[jane@nixos:~/test]$ lpq
LBP3050 is ready
no entries
```

The status monitor (`captstatusui`) still report printer is not connected as previous one. 
![2019-09-13-155937_381x354_scrot](https://user-images.githubusercontent.com/342500/64851398-83904800-d641-11e9-9efb-862e939bb3eb.png)

What are the different setting from previous one that solve ccpd connection issue here?  What should we do next?

Logs are at the same gist, the command I use is the same as previous one

```
sudo ./mtest.sh |& tee mtest.out
```
