From: "AcidDemon" <AcidDemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: make source hash reproducible
Date: Wed, 16 Dec 2026 19:57:02 +0000
Message-ID: <603264.c7783830684@nixpkgs.nixlore.dev>
In-Reply-To: <603264@nixpkgs.nixlore.dev>
References: <603264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603264#issuecomment-7783830684
X-GitHub-Login: AcidDemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this PR also need to update the source hash?

Yes, you are right. My first test passed only because Nix used the cached source. I updated the hash and tested with: 

`nix-build -A wireshark.src --check`
