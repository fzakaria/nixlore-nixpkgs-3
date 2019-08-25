From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Sun, 25 Aug 2019 09:43:42 +0000
Message-ID: <65069.c524616002@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-524616002
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have some update report

- Both `cups` and `ccpd` services are running
- Printer can be add via `ccp` protocol (the usb device number keep changing on every boot so I wrote script for that)

I think the main road block is

```
pstocapt3 write error,9.
```

I didn't capture the picture of `cupstatusui` GUI, below are what it show
```
Message: Printer Error
Check the DevicePath of /etc/ccpd.conf
```

I have collect the test scripts and outputs on this [gist](https://gist.github.com/wizzup/ae200415454789279da25812777d366a)

One more question: Do you have any idea how to set the `LogLevel` to `debug`?
```
Aug 25 16:30:47 nixos cupsd[828]: Hint: Try setting the LogLevel to "debug" to find out more.
```
