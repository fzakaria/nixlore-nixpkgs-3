From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: init at 0.0.8
Date: Mon, 23 Jul 2018 16:06:28 +0000
Message-ID: <43212.c407111895@nixpkgs.nixlore.dev>
In-Reply-To: <43212@nixpkgs.nixlore.dev>
References: <43212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43212#issuecomment-407111895
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can likely resolve my above issue: on non NixOS systems, this should be installed through the base OS if possible; otherwise one might need to install `tzdata` through nix and set up the appropriate symbolic links manually. For instance, I installed it via Ubuntu's apt and this was fine. On NixOS, I believe I heard on IRC that installing tzdata, then doing a `rebuild-switch` should do the job, but I haven't tested this as yet.
