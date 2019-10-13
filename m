From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utsushi fails to scan with ES-60W
Date: Sun, 13 Oct 2019 10:08:15 +0000
Message-ID: <71070.c541404932@nixpkgs.nixlore.dev>
In-Reply-To: <71070@nixpkgs.nixlore.dev>
References: <71070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71070#issuecomment-541404932
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well then here :smile:

Please do a full restart after the rebuild and before the testing. Can you also give information about the scanners ownership and permissions (`lsusb` to get its major and minor device node, `ls -l /dev/bus/usb/<major>/<minor>`  to get permission and ownership) and about your users groups (`groups`)? Last but not least please provide the out of `env SANE_DEBUG_DLL=4 scanimage -L`.
Also please test scanning to `PNG` as target file format.
