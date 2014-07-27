From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python wrapper generator now fixes the argv[0] for console_scripts.
Date: Sun, 27 Jul 2014 16:29:26 +0000
Message-ID: <3387.c50278260@nixpkgs.nixlore.dev>
In-Reply-To: <3387@nixpkgs.nixlore.dev>
References: <3387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3387#issuecomment-50278260
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, seems that "exec -a new-name" only works for non-script (non-shebang) programs. `(exec -a foo ./prog)` sets argv[0] for a C program, but $0 is overridden if ./prog is a script that starts with a shebang. Probably because a `#!/path/to/interpreter` line starts a new process that overrides argv[0].
