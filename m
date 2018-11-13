From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano stopped working: attempts to use a wrapped linker at runtime
Date: Tue, 13 Nov 2018 11:46:19 +0000
Message-ID: <45463.c438238082@nixpkgs.nixlore.dev>
In-Reply-To: <45463@nixpkgs.nixlore.dev>
References: <45463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45463#issuecomment-438238082
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround works, thank you.

I am positive that on my machine theano from 18.09 tries to build in `$HOME/.theano` which is actually the expected behavior ([docs][doc], [source][src]). I do not have `.theanorc` files or environment variables that could affect the build dir.

The env variables are similar to what you have shown
```
declare -x NIX_BUILD_TOP="/run/user/1063"
declare -x TEMP="/run/user/1063"
declare -x TEMPDIR="/run/user/1063"
declare -x TMPDIR="/run/user/1063"
declare -x XDG_RUNTIME_DIR="/run/user/1063"
```
but I do not get how these are relevant. Theano tries to build under `config.base_compiledir` which is `$HOME/.theano` by default and this default setting for it is not modified by the derivation.

[doc]: http://deeplearning.net/software/theano_versions/dev/library/config.html#config.base_compiledir
[src]: https://github.com/Theano/Theano/blob/3b51141a46affe9505f0e3f283020820b2c0251e/theano/configdefaults.py#L1903-L1906

I get the same errors regardless of whether I am a `theano`-only environment or a one with `pymc3` and `theano`.

So for me it is actually puzzling that your theano tries to build in `/run/user`. I can achieve that by setting `THEANORC=/run/user/$UID` but I do not see how this is useful.
