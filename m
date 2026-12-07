From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Mon, 07 Dec 2026 01:04:15 +0000
Message-ID: <595036.r6214382916@nixpkgs.nixlore.dev>
In-Reply-To: <595036@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#pullrequestreview-6214382916
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207010415.heDycD5v09fWKWbb0_S5LkCSNbzS_soJ36NPpLO3vag@z>

I don't think we need to keep git as a buildDependency as it's only used [if the .git directory exists](https://github.com/CoderDayton/nightcap/blob/v0.6.0/CMakeLists.txt#L25) and the nix builder in this case deletes the .git directory.
