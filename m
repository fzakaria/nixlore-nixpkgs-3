From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 15 Mar 2019 14:59:36 +0000
Message-ID: <57027.c473319494@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-473319494
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dconf fails tests on aarch64, just disable them there perhaps?

edit: gobject-introspection too, same failure mode:

TypeError: can only concatenate str (not "bytes") to str
> Traceback (most recent call last):
  File "/nix/store/3a8pwr7fn3vapya7hhjf0b6k0qk3q3nl-meson-0.49.1/lib/python3.7/site-packages/mesonbuild/mesonmain.py", line 112, in run
    return options.run_func(options)
  File "/nix/store/3a8pwr7fn3vapya7hhjf0b6k0qk3q3nl-meson-0.49.1/lib/python3.7/site-packages/mesonbuild/mtest.py", line 805, in run
    return th.doit()
  File "/nix/store/3a8pwr7fn3vapya7hhjf0b6k0qk3q3nl-meson-0.49.1/lib/python3.7/site-packages/mesonbuild/mtest.py", line 555, in doit
    self.run_tests(tests)
  File "/nix/store/3a8pwr7fn3vapya7hhjf0b6k0qk3q3nl-meson-0.49.1/lib/python3.7/site-packages/mesonbuild/mtest.py", line 715, in run_tests
    self.drain_futures(futures)
  File "/nix/store/3a8pwr7fn3vapya7hhjf0b6k0qk3q3nl-meson-0.49.1/lib/python3.7/site-packages/mesonbuild/mtest.py", line 732, in drain_futures
    self.print_stats(numlen, tests, name, result.result(), i)
  File "/nix/store/3a8pwr7fn3vapya7hhjf0b6k0qk3q3nl-meson-0.49.1/lib/python3.7/site-packages/mesonbuild/mtest.py", line 505, in print_stats
    result_str += "\n\n" + result.get_log()
  File "/nix/store/3a8pwr7fn3vapya7hhjf0b6k0qk3q3nl-meson-0.49.1/lib/python3.7/site-packages/mesonbuild/mtest.py", line 178, in get_log
    res += self.stde
TypeError: can only concatenate str (not "bytes") to str
