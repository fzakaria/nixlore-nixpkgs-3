From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos successfully activate broken systemd timer
Date: Sun, 24 Jun 2018 11:50:35 +0000
Message-ID: <18593.c399750701@nixpkgs.nixlore.dev>
In-Reply-To: <18593@nixpkgs.nixlore.dev>
References: <18593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18593#issuecomment-399750701
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd ignores malformed entries in unit files. This is intended functionality, to “improve boot stability” as the systemd devs say. So this is a wontfix by upstream. 

As I mentioned in https://github.com/NixOS/nixpkgs/issues/18594#issuecomment-399750489 we cannot easily check the files at build time, regrettably.
