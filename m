From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating home happens before /home is mounted
Date: Sun, 19 Jan 2020 23:35:14 +0000
Message-ID: <6481.c576060218@nixpkgs.nixlore.dev>
In-Reply-To: <6481@nixpkgs.nixlore.dev>
References: <6481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6481#issuecomment-576060218
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround, for now, has been to disable all createHome settings (n.b. some module settings enable createHome for the service users they create, so make sure to disable those too) and either create the home directories by hand, or add oneshot systemd units that create them before the corresponding services start up.
