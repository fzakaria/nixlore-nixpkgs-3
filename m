From: "n0rad" <n0rad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Show IP in login prompt (?)
Date: Mon, 18 Nov 2024 09:50:47 +0000
Message-ID: <63322.c2482457265@nixpkgs.nixlore.dev>
In-Reply-To: <63322@nixpkgs.nixlore.dev>
References: <63322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63322#issuecomment-2482457265
X-GitHub-Login: n0rad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are on a wifi connection, there is good chances that the prompt will be displayed before having the IP. In such cases it will display 127.0.0.1.

I get around it by introducing a delay with 
```
services.getty.extraArgs = [ "--delay=5" ];
```

This is pretty dirty and will display a black screen during the delay, but can be good enough on some cases like mine, for the iso install usb key.
