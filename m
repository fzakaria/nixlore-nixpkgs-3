From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: init at 4.17.1
Date: Tue, 09 Jul 2019 07:31:01 +0000
Message-ID: <64453.c509525588@nixpkgs.nixlore.dev>
In-Reply-To: <64453@nixpkgs.nixlore.dev>
References: <64453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64453#issuecomment-509525588
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for commenting @teto, this package is not that big with the development files included. It's just a sort of opinion of mine I tried to elevate when trying to split this package - In general, I think when a user installs a package he shouldn't even download to the his `/nix/store` development files.

I'll might talk about this with the upstream developer - to make this easier for us or get a hint at how I can use our `sed` abstractions to fix the paths on our end. In the meantime we'll just stick with having only 1 output. I'll note also that [qtutilities](https://github.com/Martchus/qtutilities) which depends on this and it will be packaged in an upcoming PR, compiles fine with the single output.
