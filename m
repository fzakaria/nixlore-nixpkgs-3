From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Tue, 02 Feb 2021 15:57:15 +0000
Message-ID: <85039.c771737303@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-771737303
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm somewhat of the opinion we shouldn't merge this module until we can run at least one test of the error detection (`nixosTest.rasdaemon` just confirms the sqlite database got set up (and the failure that happens when this is not the case may go away at some point), which should also indicate a running daemon)

running the tests manually on bare metal may be an adequate criterium, especially if we can't get it to work in a VM, but i'd want at least some indication this does what it is supposed to do before we serve it to our users

i seem to be under the impression there may be a way to inject errors in QEMU, if anyone can point me in the right direction for that, that may also be an adequate way to at least test something automatically
