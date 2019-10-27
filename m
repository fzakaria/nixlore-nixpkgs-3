From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.4.1 -> 2.5.0
Date: Sun, 27 Oct 2019 22:36:52 +0000
Message-ID: <72059.c546742121@nixpkgs.nixlore.dev>
In-Reply-To: <72059@nixpkgs.nixlore.dev>
References: <72059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72059#issuecomment-546742121
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests passed locally when I wrote this PR against unstable, but broke due to a dependency upgrade when rebased against master. The issue (https://github.com/glyph/automat/issues/117) has not been fixed upstream, so I applied a patch used by Arch Linux to ignore the warning for now.

I was not able to find a way to stop `buildbot-plugins.www` from depending on buildbot other than patching `setup.py` with `sed`, so that is what I ended up doing. Using `--ignore-dependencies` (or other flags) had no effect, even after removing the custom import check.

None of the plugins actually have any Python tests (`www` has Javascript tests that we don't run), so I simply set `doCheck = false` for all of them, removing the circular dependency. I was asked to do this in the past, but at the time thought it wasn't a good idea. The only reason `buildbot` was needed as a `checkInput` is that the `__init__.py` for each plugin imports it, and this is run even if there are no tests.
