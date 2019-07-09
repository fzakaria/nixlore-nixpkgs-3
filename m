From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a package for Rubinius.
Date: Tue, 09 Jul 2019 07:01:38 +0000
Message-ID: <64457.c509516645@nixpkgs.nixlore.dev>
In-Reply-To: <64457@nixpkgs.nixlore.dev>
References: <64457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64457#issuecomment-509516645
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey Brian, long time no see :)

The problem on darwin is that it doesn't accept scripts as shebangs, and the `bundlerEnv.wrappedRuby` we're using is a script that makes sure the paths for the gems are set correctly before invoking Ruby itself. That's why the shebang patching patching doesn't work.

Since I'm forced to use darwin this week for work anyway, I might as well try to get it to also work on that platform, but it will require some changes in how we setup environment variables and use `bundlerEnv`. I haven't used rbx or darwin for ages now, so will take a bit of time to get up to speed again.

I'm sure the work we're doing here can benefit a lot of people, that's why I'm chiming in :)
