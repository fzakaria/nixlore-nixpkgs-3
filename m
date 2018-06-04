From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't disable NixOS service modem-manager
Date: Mon, 04 Jun 2018 16:30:12 +0000
Message-ID: <41055.c394417385@nixpkgs.nixlore.dev>
In-Reply-To: <41055@nixpkgs.nixlore.dev>
References: <41055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41055#issuecomment-394417385
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that explains why the disable doesn't work. I was specifically looking for a service module declaration.

If the unit was declared with the NixOS module system it would not be there upon reboot so the activation scripts doesn't need to disable it again. That explains why the logic doesn't handle that corner-case.
