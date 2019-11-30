From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove networking.hostConf option
Date: Sat, 30 Nov 2019 18:05:35 +0000
Message-ID: <74032.c560006447@nixpkgs.nixlore.dev>
In-Reply-To: <74032@nixpkgs.nixlore.dev>
References: <74032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74032#issuecomment-560006447
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, missed replying to https://github.com/NixOS/nixpkgs/pull/74032#discussion_r352086480

The nsswitch file is fine as it is in NixOS now (we have a `file` module in there, meaning `/etc/hosts` will be used for lookups and glibc will honor a given `/etc/host.conf`.

I still think we should change the test to invoke `getent ahosts $hostname` instead of providing our own python test script.
