From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python packages installing absolute paths to $out/lib/python-xxx/site-packages
Date: Fri, 22 May 2020 22:33:05 +0000
Message-ID: <23438.c632933408@nixpkgs.nixlore.dev>
In-Reply-To: <23438@nixpkgs.nixlore.dev>
References: <23438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23438#issuecomment-632933408
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite easy to accidentally package something missing its runtime dependencies due to its `setup.py` misusing `sys.prefix` in this way; I ran into this with #86683 (fixed upstream in https://github.com/Nicotine-Plus/nicotine-plus/pull/166). Perhaps the Python packaging machinery should have a simple check that you haven't created a `nix` directory in `sys.prefix` so that this error would at least result in a noisy failure rather than silent breakage?
