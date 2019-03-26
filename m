From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run check phase by default
Date: Tue, 26 Mar 2019 20:24:05 +0000
Message-ID: <33599.c476834311@nixpkgs.nixlore.dev>
In-Reply-To: <33599@nixpkgs.nixlore.dev>
References: <33599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33599#issuecomment-476834311
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any examples of ```make check``` actually changing the build output? It's definitely possible but I would suspect very rare. The check phase happens before the install so I find it very unlikely that it would mess with the install. The installCheckPhase is a different story though. We could try a few tricks like making $out read only for the duration of checkPhase and installCheckPhase.
