From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio fails to upload
Date: Wed, 10 Jan 2018 14:38:29 +0000
Message-ID: <31136.c356620912@nixpkgs.nixlore.dev>
In-Reply-To: <31136@nixpkgs.nixlore.dev>
References: <31136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31136#issuecomment-356620912
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have an avr handy to confirm avrdude works with the current platformio 3.5.0 package in master, but I can confirm that it ran to the point it hangs on the port

```
[mog@worklaptop:~/platest]$ pio run -t upload --upload-port /dev/ttyUSB0
[Wed Jan 10 09:33:43 2018] Processing diecimilaatmega168 (platform: atmelavr; board: diecimilaatmega168; framework: arduino)
----------------------------------------------------------------------------------------------------------------------------------
Verbose mode can be enabled via `-v, --verbose` option
Collected 24 compatible libraries
Looking for dependencies...
No dependencies
Looking for upload port...
Use manually specified: /dev/ttyUSB0
Uploading .pioenvs/diecimilaatmega168/firmware.hex
```

Can someone with privileges move cherrypick the commit into 17.09 ?
