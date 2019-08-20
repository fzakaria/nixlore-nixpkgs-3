From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Tue, 20 Aug 2019 09:25:55 +0000
Message-ID: <65069.c522932613@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-522932613
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizzup It seems that I was a bit overengineering this as I added a FHS user env that may not be needed.

I have written a new `canon-cups-capt-config-no-fhs.nix` config that works here.
I was at least able to add the printer with `padmin -p LBP3050 -m CNCUPSLBP3050CAPTK.ppd -v ccp://localhost:59687 -E` and use it to print. Obviously, it fails with 
```
$ sudo journalctl --unit=cups.service
...
aoû 20 11:14:41 klatch cupsd[6843]: pstocapt3 write error,9.
aoû 20 11:14:41 klatch cupsd[6843]: ccp send_data error, exit
...
```

but this is a good start.

The file also includes `environment.systemPackages = [ canon-cups-capt ];` so you should get `ccpdadmin` and `captstatusui` in your command line.

Can you paste here the output of `ccpdadmin` and test `captstatusui -P LBP3050` ?
