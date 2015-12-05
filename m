From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dmd: Adding gcc runtime dependency
Date: Sat, 05 Dec 2015 08:25:54 +0000
Message-ID: <11327.c162160656@nixpkgs.nixlore.dev>
In-Reply-To: <11327@nixpkgs.nixlore.dev>
References: <11327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11327#issuecomment-162160656
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right about doing another PR for the updates. Will also look if I can reproduce your problem with the std.path unittest. I guess you ran the build/test on master channel of NixOS?

The other thing is, there is still the unresolved curl dependency issue in the 2.067.1 package. It's fixed by my checkPhase commit so I don't know if it would work that way in 2.067.1 because they changed the libcurl resolution in 2.069 afaik.

For now I am not interested in fixing 2.067.1 but going forward with 2.069 leaving this PR closed.
