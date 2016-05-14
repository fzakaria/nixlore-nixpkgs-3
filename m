From: "bkase" <bkase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racerd: init at 0.1.1
Date: Sat, 14 May 2016 07:07:04 +0000
Message-ID: <15444.c219205196@nixpkgs.nixlore.dev>
In-Reply-To: <15444@nixpkgs.nixlore.dev>
References: <15444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15444#issuecomment-219205196
X-GitHub-Login: bkase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea what would cause this to fail in travis but not on my machine?

```
output path ‘/nix/store/9zl9k5jp6lha21jdk0cnzs9rmcakkfj4-racerd-0.1.1-fetch’ has r:sha256 hash ‘00qcdxbanc81if5639y263qw9xgi6a97vwkc56b64sqbhw1ms5ay’ when ‘0i1y57kv2yacw4ndqdc2pp56kvrd76fcwss8vqf2bh9whvdfqjfx’ was expected
cannot build derivation ‘/nix/store/0b4a7kdy6dfgwa4xmk0c3c829zrdaqsh-racerd-0.1.1.drv’: 1 dependencies couldn't be built
killing process 4359
error: build of ‘/nix/store/0b4a7kdy6dfgwa4xmk0c3c829zrdaqsh-racerd-0.1.1.drv’ failed
The invocation of "nix-build -A racerdRust -A vimPlugins.YouCompleteMe /home/travis/.nox/nixpkgs" failed
```

It looks like this is what I specified as the `depsSha256`
