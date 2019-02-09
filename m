From: "refnil" <refnil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd user services are not reloaded on nix-rebuild
Date: Sat, 09 Feb 2019 17:35:45 +0000
Message-ID: <29146.c462063639@nixpkgs.nixlore.dev>
In-Reply-To: <29146@nixpkgs.nixlore.dev>
References: <29146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29146#issuecomment-462063639
X-GitHub-Login: refnil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the pull request #44990 fix this issue. It makes the switch-to-configuration.pl script call `systemctl --user daemon-reload` for each currently login user.
