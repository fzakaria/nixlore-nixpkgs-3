From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Tue, 17 Jul 2018 19:31:51 +0000
Message-ID: <43308.c405700971@nixpkgs.nixlore.dev>
In-Reply-To: <43308@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#issuecomment-405700971
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, but I mean, if I were to try out hydron, I'd first start the service, it would create the dataDir/images, and touch the once file (in your current implementation). And *then* I will put my 2000 files in there, it imports it via -f and is slow because of that.

So this current solution certainly isn't very good. Why does it support 2 ways of doing that anyways (`import -f` and `import; fetch` seem to do the same)? If it's really the case that the user has to decide what to use based on amount of imports, maybe it would be best to choose one of them based on how many new files the import directory contains?
