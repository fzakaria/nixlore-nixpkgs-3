From: "QuentinI" <QuentinI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] summon: init at 0.8.2
Date: Thu, 21 May 2020 11:30:28 +0000
Message-ID: <87969.c632035333@nixpkgs.nixlore.dev>
In-Reply-To: <87969@nixpkgs.nixlore.dev>
References: <87969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87969#issuecomment-632035333
X-GitHub-Login: QuentinI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek You can specify path to provider executable via `-p` flag, e.g. `summon -p $(which gopass)` in shell or something like `summon -p ${pkgs.gopass}/bin/gopass` in nix expressions. It would be easier, of course, if you could just write `summon -p gopass`, but I imagine most people would want to call summon via scripts anyway, so maintaining a patch for that would be quite an overkill IMO.
