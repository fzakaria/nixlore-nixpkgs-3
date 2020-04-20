From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptags: init at 0.3.2
Date: Mon, 20 Apr 2020 21:40:34 +0000
Message-ID: <85112.c616825128@nixpkgs.nixlore.dev>
In-Reply-To: <85112@nixpkgs.nixlore.dev>
References: <85112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85112#issuecomment-616825128
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhipple I had a look at your solution to make `git ls-files` work, using `fetchSubmodules` and `leaveDotGit`.
When looking for documentation about these options, I have found interesting arguments about avoiding using `leaveDotGit` as it might break the deterministic nature of the builds.

I think the safer approach here is to simply run the binary as a sanity check.
