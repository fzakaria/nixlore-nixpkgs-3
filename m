From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel with rules_typescript does not work
Date: Tue, 24 Jul 2018 21:16:37 +0000
Message-ID: <43955.c407554990@nixpkgs.nixlore.dev>
In-Reply-To: <43955@nixpkgs.nixlore.dev>
References: <43955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43955#issuecomment-407554990
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could patch the runfiles.bash file. That one comes from Bazel, not rules_typescript, and it's arguably the correct thing to hardcode absolute paths in that file.

`use_default_shell_env = True` is scary, because it potentially hurts hermeticity, except when using `--experimental_strict_action_env` (which is slated to become the future in the next few releases of Bazel). So I guess patching `runfiles.bash` is the better long-term fix.
