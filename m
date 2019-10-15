From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.09] swapDevices.*.randomEncryption possible entropy starvation during boot
Date: Tue, 15 Oct 2019 19:25:04 +0000
Message-ID: <71204.c542366770@nixpkgs.nixlore.dev>
In-Reply-To: <71204@nixpkgs.nixlore.dev>
References: <71204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71204#issuecomment-542366770
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically there are two ways to fix this issue:
1) Find out why 19.03 had enough entropy but 19.09 seems to lack entropy during swap initialization and mitigate this
2) setup swap at a later time during boot, which obviously only works if the swap is not critical to the boot process

I'm going to work on this later, but if you have any ideas or suggestions, feel free to comment.
