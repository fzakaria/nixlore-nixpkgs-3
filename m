From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.faker: fix build
Date: Tue, 07 May 2019 23:05:30 +0000
Message-ID: <61110.c490285990@nixpkgs.nixlore.dev>
In-Reply-To: <61110@nixpkgs.nixlore.dev>
References: <61110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61110#issuecomment-490285990
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace yep I noticed that after a little bit, I've fixed that locally but have now run into a problem that I don't know how to solve. `Faker` depends on `more-itertools<6.0.0` which I can handle here, but then I run into an issue that `pytest` depends on `more-itertools` too and will cause a clash because its using the packaged 6.0.0. I'm stumped on how to fix.

Pushing what I have now.
