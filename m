From: "yegle" <yegle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package build fails: too many directories
Date: Wed, 07 Oct 2015 04:45:01 +0000
Message-ID: <9707.c146075784@nixpkgs.nixlore.dev>
In-Reply-To: <9707@nixpkgs.nixlore.dev>
References: <9707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9707#issuecomment-146075784
X-GitHub-Login: yegle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally find the solution:

``` bash
while true
do
    mv confdir-14B---/confdir-14B--- a
    if [[ $? -ne 0 ]]
    then
        break
    fi
    rm -rf confdir-14B---
    mv a confdir-14B---
done
```
