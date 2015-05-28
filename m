From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running a command in udev rule does not work
Date: Thu, 28 May 2015 00:09:59 +0000
Message-ID: <8026.c106117328@nixpkgs.nixlore.dev>
In-Reply-To: <8026@nixpkgs.nixlore.dev>
References: <8026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8026#issuecomment-106117328
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution is to use `pkgs.stdenv.shell` :)

```
RUN+="${pkgs.stdenv.shell} -c 'echo 1040 > /sys/bus/hid/devices/0003\:0EEF\:0001.*/quirks'"
```
