From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Typo in configuration option security.virtualization.flushL1DataCache
Date: Fri, 19 Jul 2019 06:56:54 +0000
Message-ID: <65044.c513115896@nixpkgs.nixlore.dev>
In-Reply-To: <65044@nixpkgs.nixlore.dev>
References: <65044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65044#issuecomment-513115896
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd accept a PR to fix the spelling issue. I suppose the reason why the latter option shows up is that the description refers to the former. The relationship is that disabling SMT is required to fully mitigate the concerns over data leaks to/from malicious guests (leaks between hyperthreads on the same physical core, due to shared caches and whatnot). EDIT: that is, flushL1DataCache is strictly related to VMs, disabling SMT is not.
