From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu_test: disable features that are not needed for tests (closure 641 -> 335.3M)
Date: Mon, 19 Oct 2020 22:08:17 +0000
Message-ID: <49403.c712469280@nixpkgs.nixlore.dev>
In-Reply-To: <49403@nixpkgs.nixlore.dev>
References: <49403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49403#issuecomment-712469280
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the initial description:

###### Motivation for this change

This is an attempt to change the NixOS test runner in a way that allows faster iteration on lower-level parts of the system by reducing the number of packages that contribute to the test closure size.

While `qemu_test` has always been a bit slimmer then one of its siblings it wasn't really "slim" in comparison. With this PR we reduce the closure size of `qemu_test` to about 335MB from previously > 640MB.

One of the changes this introduces (based on the discussion when this PR was first opened) is that test drivers will now come without any graphical support by default. There is a new attribute to the tests (`driverInteractive`) that comes with the full feature set of QEMU including the graphical output and sound.

Also, while running VM tests, we will use the QEMU Guest Agent from the corresponding QEMU package as otherwise we'd not have gained much.

I removed `systemd ` from `iputils` as that was only used to toggle the systemd unit generation (that we aren't using on systemd anyway). There are no references to systemd in the runtime closure. The required patch has been submitted upstream and is awaiting feedback.

###### Things done
- I executed a few tests nothing more fancy. What are good candidates to verify it doesn't break more fancy tests?
   - [X] tests.installer.simple.x86_64-linux
   - [X] tests.installer.zfsroot.x86_64-linux
   - [X] tests.vault.x86_64-linux
   - [X] tests.mpd.x86_64-linux
   - [X] tests.containers-ipv4.x86_64-linux
