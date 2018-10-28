From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix darwin build
Date: Sun, 28 Oct 2018 22:05:27 +0000
Message-ID: <49226.c433745808@nixpkgs.nixlore.dev>
In-Reply-To: <49226@nixpkgs.nixlore.dev>
References: <49226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49226#issuecomment-433745808
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Any idea what's going on here? I think the rust update broke this again, I get this failure now.
```
 0:53.35 js/src> Creating config.status
 0:53.58 Creating config.status
 0:54.11 Reticulating splines...
 0:54.85 Traceback (most recent call last):
 0:54.85   File "/private/tmp/nix-build-firefox-unwrapped-63.0.drv-0/firefox-63.0/configure.py", line 123, in <module>
 0:54.85     sys.exit(main(sys.argv))
 0:54.85   File "/private/tmp/nix-build-firefox-unwrapped-63.0.drv-0/firefox-63.0/configure.py", line 34, in main
 0:54.85     return config_status(config)
 0:54.85   File "/private/tmp/nix-build-firefox-unwrapped-63.0.drv-0/firefox-63.0/configure.py", line 118, in config_status
 0:54.85     return config_status(args=[], **encode(sanitized_config, encoding))
 0:54.85   File "/private/tmp/nix-build-firefox-unwrapped-63.0.drv-0/firefox-63.0/python/mozbuild/mozbuild/config_status.py", line 143, in config_status
 0:54.85     definitions = list(definitions)
 0:54.85   File "/private/tmp/nix-build-firefox-unwrapped-63.0.drv-0/firefox-63.0/python/mozbuild/mozbuild/frontend/emitter.py", line 185, in emit
 0:54.85     objs = list(emitfn(out))
 0:54.85   File "/private/tmp/nix-build-firefox-unwrapped-63.0.drv-0/firefox-63.0/python/mozbuild/mozbuild/frontend/emitter.py", line 1184, in emit_from_context
 0:54.85     for obj in self._handle_linkables(context, passthru, generated_files):
 0:54.85   File "/private/tmp/nix-build-firefox-unwrapped-63.0.drv-0/firefox-63.0/python/mozbuild/mozbuild/frontend/emitter.py", line 847, in _handle_linkables
 0:54.85     'be added to %s once: %s' % (symbol, f), context)
 0:54.85 mozbuild.frontend.reader.SandboxValidationError:
```
