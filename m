From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Sat, 16 Jun 2018 00:10:08 +0000
Message-ID: <42075.c397771015@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-397771015
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like sha1sum is actually a winetricks dependency rather than a lutris
dependency. Lutris ships it's own build of winetricks with the client.

Also, just a PSA: I'd test out the lutris package in a VM, as it seems like
winetricks doesn't like it when it's missing dependencies and seems to have
wiped my /home folder, last screenshot I uploaded seems to be related, as
lutris doesn't use RM through bash.

Currently running testdisk on my drive to see if I can recover it. Looks
like most of the files are recoverable however since nothing else got
written before I shut my computer off.

Again, seems to be related to winetricks, not lutris.

On Fri, Jun 15, 2018, 8:00 PM Yegor Timoshenko <notifications@github.com>
wrote:

> @Chiiruno <https://github.com/Chiiruno> export
> QT_QPA_PLATFORM_PLUGIN_PATH=$(nix-build '<nixpkgs>' -A
> qt5.qtbase)/lib/qt-5.10/plugins/platforms will likely help (could be part
> of buildFHSUserEnv runScript).
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-397769931>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AF42h0X8IugX5yFYT5-b1n4EL28Udf-Tks5t9EqHgaJpZM4Up9vv>
> .
>
