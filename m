From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.wrapPython: fix makeWrapperArgs
Date: Sat, 28 Dec 2019 21:09:33 +0000
Message-ID: <76283.c569451304@nixpkgs.nixlore.dev>
In-Reply-To: <76283@nixpkgs.nixlore.dev>
References: <76283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76283#issuecomment-569451304
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `local` is function scoped, we can just do

```bash
set -eux

c() {
    if [[ "$(declare -p makeWrapperArgs)" =~ ^'declare -a makeWrapperArgs=' ]]; then
        local -a user_args=("${makeWrapperArgs[@]}")
    else
        local -a user_args="($makeWrapperArgs)"
    fi

    local -a wrapProgramArgs=("${wrap_args[@]}" "${user_args[@]}")

    declare -p wrapProgramArgs
}

makeWrapperArgs=
c
makeWrapperArgs=()
c
```

→

```bash
set -eux

c() {
    if [[ "$(declare -p makeWrapperArgs)" =~ ^'declare -a makeWrapperArgs=' ]]; then
        local -a user_args=("${makeWrapperArgs[@]}")
    else
        local -a user_args="($makeWrapperArgs)"
    fi

    local -a wrapProgramArgs=("${wrap_args[@]}" "${user_args[@]}")

    declare -p wrapProgramArgs
}

makeWrapperArgs=
c
makeWrapperArgs=()
c
```
