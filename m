From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 4.3.2 -> 5.0.1
Date: Sun, 05 May 2019 14:11:53 +0000
Message-ID: <60744.c489430192@nixpkgs.nixlore.dev>
In-Reply-To: <60744@nixpkgs.nixlore.dev>
References: <60744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60744#issuecomment-489430192
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not wait for the tests to work out. These need some extra work and do not appear to be critical. The failures revolve around build problems that appear to be Nix-specific. They did not immediately indicate to me that the resulting swift compiler was broken.

Regarding your additional commits:
* I also tested building with default clang and would agree to use the stable version. Hardcoding clang_5 does not appear to have an obvious benefit.
* Regarding `nativeBuildInputs`: I think it conveys the intent of these dependencies better, so even if cross-builds are currently untested, I think this is a good idea to separate the dependencies we are confident about.
* Installing the editor integration sounds like a good idea as well. I wonder why the build presets only include it in the Darwin builds. Maybe this change should be propagated upstream?

In summary: I would vote for including all your proposed changes. If you want, I can include those in my pull request and retry the entire build at my end tomorrow.
