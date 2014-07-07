From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Remove bash-ism in setup-hook.sh
Date: Mon, 07 Jul 2014 14:50:59 +0000
Message-ID: <3204.c48188462@nixpkgs.nixlore.dev>
In-Reply-To: <3204@nixpkgs.nixlore.dev>
References: <3204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3204#issuecomment-48188462
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aherrmann, the `/bin/sh` path in that file is going to be replaced with the full path to `bash` by the processing hook of the generic stdenv builder. Just look at the file that gets installed when you instantiate your `myEnv`, it clearly refers to bash all over the place. For example:

```
#!/nix/store/ihmkc7z2wqk3bbipfnlh0yjrlfkkgnv6-bash-4.2-p45/bin/sh  

OLDPATH="$PATH"
OLDTZ="$TZ"
source /nix/store/ra1ds2ka1s1j67gc2rxd3wk692i662if-env-sdl/dev-envs/sdl

PATH="$PATH:$OLDPATH"
export PS1="\nsdl:[\u@\h:\w]\$ "
export NIX_MYENV_NAME="sdl"
export buildInputs
export NIX_STRIP_DEBUG=0
export TZ="$OLDTZ"

/nix/store/s4zia7hhqkin1di0f187b79sa2srhv6k-bash-4.2-p45/bin/bash --norc
```
