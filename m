From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Fri, 03 Apr 2020 16:07:38 +0000
Message-ID: <84158.c608526869@nixpkgs.nixlore.dev>
In-Reply-To: <84158@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#issuecomment-608526869
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now I'm using a makeshift wrapper for reading and showing messages, but the implementation is works only on bash due to the requirement on `type`.

```
    if [ ! "$(type -t _read)" = "function" ]; then
      _read() {
        local pwd
        pwd="$(plymouth ask-for-password "$@")"
        printf "$pwd"
      }
    fi

    if [ ! "$(type -t _prompt)" = "function" ]; then
      _prompt() {
        plymouth display-message "$@"
      }
    fi
```

but this ends up becoming far over-complicated because of the differing usages of outputting within initrd (or unless we enforce a strict format for the function, like for `_read` plymouth can only do `--text "$1"` and `_prompt` can only do `--text "$1"` which would probably work just fine).

Not sure on how to replicate non-newline displaying of messages, but it can be partially mitigated by having a sort of message history in the plymouth theme itself (bottom right on the image).
![Screenshot_2020-04-03_12-49-38](https://user-images.githubusercontent.com/22758444/78385310-a405fc80-75a9-11ea-841a-06b9bd3a7892.png)
