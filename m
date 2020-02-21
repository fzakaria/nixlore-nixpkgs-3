From: "matthiaskrgr" <matthiaskrgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cache: init at 0.3.4
Date: Fri, 21 Feb 2020 14:53:09 +0000
Message-ID: <77310.c589686660@nixpkgs.nixlore.dev>
In-Reply-To: <77310@nixpkgs.nixlore.dev>
References: <77310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77310#issuecomment-589686660
X-GitHub-Login: matthiaskrgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I guess you are running `cargo test` in some kind of sandboxed environment which has no connection to the outside world?

I did a quick experiment and these should be the tests that require internet connectivity:
````
CARGO_HOME_subdirs_are_known
alternative_registry_works
remove_dirs
build_and_check_size_test
spurious_files_in_cache_test
````
Maybe I can add some kind of feature flag that only runs offline-tests and skips those.
