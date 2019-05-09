From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Thu, 09 May 2019 21:57:08 +0000
Message-ID: <60943.c491083141@nixpkgs.nixlore.dev>
In-Reply-To: <60943@nixpkgs.nixlore.dev>
References: <60943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60943#issuecomment-491083141
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filed the VirtualBux bug for the guru meditation: https://www.virtualbox.org/ticket/18632
Basically, it is an issue specific to using software virtualization AND enabling a serial port. Reproducing it was tricky because on common configurations (i.e. modern 32-bit kernels with modern CPUs and VBox software virtualization), guests kernel-panic before the point where the guru meditation occur. That can be worked around by setting the `--cpu-profile` option on the VM (see ticket), which is unnecessary for NixOS tests because the KVM VM already presents an older CPU.

I pushed all the changes as a single commit. The tests now run with SW virtualization as before but disable the virtual UART to work around the guru meditation (this suppresses all console output from guests). There are now flags to enable nested KVM, to turn the UART back on and to run 64-bit guests (the latter two require nested KVM). 64-bit guests in fact work (all that is different is the machine `system` and the virtualbox `ostype` option).

Let's get this merged now.
