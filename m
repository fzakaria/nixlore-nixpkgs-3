From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcec fails to communicate via HDMI-CEC on Raspberry Pi 3B
Date: Wed, 20 May 2020 10:34:43 +0000
Message-ID: <88299.c631392486@nixpkgs.nixlore.dev>
In-Reply-To: <88299@nixpkgs.nixlore.dev>
References: <88299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88299#issuecomment-631392486
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you enable raspberry pi support for libcec? This is a compile time option which it did not make sense to enable by default. You should be able to use it with the following overlay:

```nix
self: super: {
  libcec = super.libcec.override { inherit (self) libraspberrypi; };
}
```
