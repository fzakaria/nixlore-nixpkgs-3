From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken swraid boot/shutdown sequence
Date: Thu, 05 May 2016 11:43:53 +0000
Message-ID: <15226.c217133482@nixpkgs.nixlore.dev>
In-Reply-To: <15226@nixpkgs.nixlore.dev>
References: <15226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15226#issuecomment-217133482
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd go for the boring solution since pkill doesn't seem capable of too complicated expressions:

```
for pid in $(pgrep -v -f '@'); do
    # Don't send signals to kernel threads as unexpected things can happen (Issue #15226)
    # Detection method from http://stackoverflow.com/questions/12213445/identifying-kernel-threads
    if [ "$(cat /proc/$pid/cmdline)" != "" ]; then
        kill -9 "$pid"
    fi
done
```

Not sure if the `$()` construct creates any temporary processes that the `pgrep` could catch, though...
