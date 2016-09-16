From: "jolmg" <jolmg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get nokogiri, a rails dependency, to build with bundlerEnv
Date: Fri, 16 Sep 2016 08:46:08 +0000
Message-ID: <18401.c247549563@nixpkgs.nixlore.dev>
In-Reply-To: <18401@nixpkgs.nixlore.dev>
References: <18401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18401#issuecomment-247549563
X-GitHub-Login: jolmg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `pkg.pkgconfig` to `buildInputs` in either/both nokogiri and/or pkg-config failed to work. Did an `strace` on the `gem install` call, only found that the error came right after trying to stat a `Makefile` and finding it didn't exist. I guess `extconf.rb` makes `Makefile`s.. I'm going to read more on ruby's native extension mechanism tomorrow/today; going to bed now..
