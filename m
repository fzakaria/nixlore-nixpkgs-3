From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium is not adequately sandboxed on Linux 3.4
Date: Sun, 01 Sep 2013 11:40:53 +0000
Message-ID: <895.c23623317@nixpkgs.nixlore.dev>
In-Reply-To: <895@nixpkgs.nixlore.dev>
References: <895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/895#issuecomment-23623317
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although you are probably right, I would not like to run a web browser with setuid root :)
If we implement this, I hope it will be conditionally, based on the kernel version.

I think the easiest would be to use NixOS' `security.setuidPrograms` setting if you want this.
It's easy to add this there if the configured kernel is < 3.8, but that would add "chromium" to everybody's system profile, whether they have it installed or not.

The only "clean" way to both install chromium and add it to setuidPrograms, would be to create a full nixos module just for chromium.

`programs.chromium.enable = true;`

Which sounds a bit like overkill.
