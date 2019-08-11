From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sun, 11 Aug 2019 18:37:05 +0000
Message-ID: <66482.c520250414@nixpkgs.nixlore.dev>
In-Reply-To: <66482@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#issuecomment-520250414
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding systemd-coredump:

We seem to currently have a `systemd.coredump` module, which duplicates the `kernel.core_pattern` from the upstream systemd unit if `systemd.coredump.enable` is set to true, otherwise sets it back to `core`.

I was a bit baffled `coredumpctl` doesn't save coredumps on NixOS by default, and wonder if it's time to merge the things enabled there to the systemd module itself (and remove the module) - people could still get the old behaviour by setting `boot.kernel.sysctl."kernel.core_pattern" = "core"`.

@nh2, @Jookia @auntieNeo, what do you think?
