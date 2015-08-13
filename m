From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RethinkDB 2.2.4 Build Failure Darwin
Date: Thu, 13 Aug 2015 18:49:02 +0000
Message-ID: <9216.c130799660@nixpkgs.nixlore.dev>
In-Reply-To: <9216@nixpkgs.nixlore.dev>
References: <9216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9216#issuecomment-130799660
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington Turns out this is related to this commit https://github.com/NixOS/nixpkgs/commit/5b0a676d5b29ed1586a18cb35ed508ec48600a8f#diff-47969f195e59d7d15bf8e0b587a7f8e3. Jemalloc does not work with Darwin so `--with-jemalloc` is the main problem but really on Darwin the configureFlags can be blank. I will try and submit a PR for that change if no one else gets to it first.
