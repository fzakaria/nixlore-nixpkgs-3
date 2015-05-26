From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reconnect to machine after hibernation in a test
Date: Tue, 26 May 2015 12:13:23 +0000
Message-ID: <8005.c105502336@nixpkgs.nixlore.dev>
In-Reply-To: <8005@nixpkgs.nixlore.dev>
References: <8005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8005#issuecomment-105502336
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because the test script cannot reconnect to the backdoor in the VM, because it's already running. Maybe it should be stopped before hibernation and restarted afterwards?

Alternatively, on the Perl side, you could set `$machine->{connected}` so that `connect()` will skip waiting for the backdoor to connect.
