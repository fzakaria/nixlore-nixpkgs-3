From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-{4,5}: prefer python3, much friendlier for cross
Date: Tue, 23 Jan 2018 15:09:58 +0000
Message-ID: <34178.c359819967@nixpkgs.nixlore.dev>
In-Reply-To: <34178@nixpkgs.nixlore.dev>
References: <34178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34178#issuecomment-359819967
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, big problem. Or at the very least, needs to be tested very carefully. We have a delicate bootstrapping dance on darwin that by necessity includes python _only_ for the sake of clang (because otherwise I'd sure as hell kill it), and it currently includes python2. So unless you've gone and carefully updated that, this will kill the platform.
