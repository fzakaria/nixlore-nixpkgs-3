From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager: uses hardcoded path to ping
Date: Tue, 22 Mar 2016 15:09:13 +0000
Message-ID: <14103.c199858151@nixpkgs.nixlore.dev>
In-Reply-To: <14103@nixpkgs.nixlore.dev>
References: <14103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14103#issuecomment-199858151
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you hard-code a call-out to a path that typically only ever exists on NixOS, then the resulting binary will be NixOS only (i.e., it will fail to work on !NixOS out of the box). There are several packages that do this, already, but IMO that's not a good thing.
