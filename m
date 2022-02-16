From: "j-steinbach" <j-steinbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Wed, 16 Feb 2022 13:15:20 +0000
Message-ID: <80936.c1041480366@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1041480366
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lapp0 I have good and bad news :)

The good news is: you are still sane, this indeed doesn't work again!

The bad news: it now is also broken for me :)

I wanted to share my config with you, updated my flake and... the rest is known.

My guess is that we need to identify the correct mix of `kernel` and `nvidia` packages. And then withhold from updating if they don't match. How to do that? No idea.

----

```shell
 ↳ glxgears
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  152 (GLX)
  Minor opcode of failed request:  3 (X_GLXCreateContext)
  Value in failed request:  0x0
  Serial number of failed request:  28
  Current serial number in output stream:  29
```

```
 ↳ nvidia-smi
Failed to initialize NVML: Driver/library version mismatch
```
