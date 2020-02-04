From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious "bash: hash: hashing disabled" when activating virtualenv
Date: Tue, 04 Feb 2020 14:52:13 +0000
Message-ID: <69396.c581946318@nixpkgs.nixlore.dev>
In-Reply-To: <69396@nixpkgs.nixlore.dev>
References: <69396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69396#issuecomment-581946318
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch is not enough as it makes the `activate` script return exit code 1 _silently_ on NixOS.

I was bitten by this today by automation siently dying with no error whatsoever, and I tracked it back down to the PR by tracing bash scripts https://github.com/python/cpython/pull/17966/files :/

If you have scripts that assert that `activate` succeeds, this is a hard one to debug.

The patch should also not make the script return exit code `1` if `hash`'ing is not available.

Something like this:

```
    if [ -n "${bash-}" ] || [ -n "${zsh_version-}" ] ; then
        hash -r 2>/dev/null || true
    fi

```
