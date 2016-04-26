From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent module: run in foreground as upstream recommends
Date: Tue, 26 Apr 2016 08:52:53 +0000
Message-ID: <14994.c214672489@nixpkgs.nixlore.dev>
In-Reply-To: <14994@nixpkgs.nixlore.dev>
References: <14994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14994#issuecomment-214672489
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things should only run in the foreground if they provide startup notification to systemd. Otherwise the unit will reach "started" state despite not being ready. (Of course the unit may not be ready if it forks either, but that's generally the convention.) Does ssh-agent do startup notification?
