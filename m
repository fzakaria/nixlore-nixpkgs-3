From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: don't leave vde1.ctl around
Date: Sat, 28 Mar 2020 18:51:38 +0000
Message-ID: <83598.c605503329@nixpkgs.nixlore.dev>
In-Reply-To: <83598@nixpkgs.nixlore.dev>
References: <83598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83598#issuecomment-605503329
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating these in a new tempdir sounds like a better idea - with this PR we still can't run multiple tests interactively, and if the process terminates ungracefully, we might still not clean up properly. If we create these in a temporary directory, we don't need to care ;-)
