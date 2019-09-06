From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Fri, 06 Sep 2019 08:19:37 +0000
Message-ID: <65069.c528760568@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-528760568
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just found the culprit for the "'Can't connect to CCPD" cups status error. You need to define 59687 (the port configured in lpadmin) in ccpd.conf
```
<Ports>
# Status Monitor API socket port
#  Default PORT  59787
UI_Port  59787
PDATA_Port  59687
</Ports>
```
It is in the sample ccpd.conf, but not in the one written by ccpdadmin on its first invocation.
