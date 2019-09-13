From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Fri, 13 Sep 2019 09:38:18 +0000
Message-ID: <65069.c531171914@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-531171914
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ccp trace is perfect, the ccpd trace is strange. 
Do you see at the end of ccp when it reads and writes to the tcp socket of ccpd ? (https://gist.github.com/wizzup/ae200415454789279da25812777d366a#file-ccp-trace-L3370)

There are a lot of `[pid  1334] read(3, "CCP3\1\0\0\0", 8)  = 8`, which means that ccpd must write it on the other end, but it does not appear as writes in your ccpd trace. This means that ccp is speaking with another ccpd running.

To kill ccpd properly, you first need to `sudo systemctl stop ccpd`, and then you may have to kill the processes like you do in mtest.sh, except that on some occasions I had to `kill -9` instead of kill.
If the service is not stopped, it will restart ccpd after the kill. Stopping the service should kill ccpd, but...

Not sure if you run your entire script with sudo, but ccpd needs admin rigts to run properly. You have to sudo strace it. (strace sudo does not work because sudo does not allow being traced)
