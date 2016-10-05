From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: darwin compatibility
Date: Wed, 05 Oct 2016 20:22:10 +0000
Message-ID: <19261.c251788090@nixpkgs.nixlore.dev>
In-Reply-To: <19261@nixpkgs.nixlore.dev>
References: <19261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19261#issuecomment-251788090
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I wouldn't expect them to help with that. Building with `enablePython = true;` works, so it's not totally hopeless. Before opening this PR, I had been using a more complicated OpenCV build against python3 and python27, but it was too tightly coupled to be useful outside of a carefully constructed environment.

One issue I've seen is that OpenCV wants Python2.7 to build with, and it scours the machine trying to find one. I'm trying a build now that unconditionally pulls in Python 2.7, so that the `python35Packages.opencv3` package can substitute itself in for the generic `pythonPackages` argument without interfering with the python-2.7 used during the build. We'll see if that works, but we should make this a separate PR since it wouldn't be darwin specific and other people would need to chime in.

Edit: As someone who has compiled opencv a dozen times over the past couple days, accept my condolences that your build failed so far along. Those are the worst. 😢
