From: "max-baz" <max-baz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: browserpass not working ("Error: Specified native messaging host not found.")
Date: Thu, 15 Nov 2018 19:47:51 +0000
Message-ID: <50425.c439167221@nixpkgs.nixlore.dev>
In-Reply-To: <50425@nixpkgs.nixlore.dev>
References: <50425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50425#issuecomment-439167221
X-GitHub-Login: max-baz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll add some details to help you investigate. You package installs [host.json](https://github.com/browserpass/browserpass/blob/master/chrome/host.json) file which defines `path` to the `browserpass` binary (in place of `%%replace%%` placeholder). The message "Specified native messaging host not found" very much suggests that the binary is not present at that location.
