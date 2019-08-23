From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Fri, 23 Aug 2019 08:45:11 +0000
Message-ID: <65069.c524230091@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-524230091
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's a totally different issue.

You could collect information as described in https://wiki.ubuntu.com/DebuggingPrintingProblems or some other thread for a similar issue. It looks like you will have to inspect syslog to understand what happens in udev.

Now I am not even sure this /dev/lp0 is really needed for the printer. Did you try `lpadmin -p LBP3050 -m CNCUPSLBP3050CAPTK.ppd -v ccp://localhost:59687` again ?
