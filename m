From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc build fails on staging
Date: Tue, 29 Jan 2019 11:45:19 +0000
Message-ID: <54870.c458510720@nixpkgs.nixlore.dev>
In-Reply-To: <54870@nixpkgs.nixlore.dev>
References: <54870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54870#issuecomment-458510720
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! Upon inspection I'm seeing the warning but it's not an error (??):

```
bison --yacc --name-prefix=__gettext --output /build/build/intl/plural.c plural.y
plural.y:46.1-7: warning: POSIX Yacc does not support %define [-Wyacc]
 %define api.pure full
 ^~~~~~~
plural.y:47.1-7: warning: POSIX Yacc does not support %expect [-Wyacc]
 %expect 7
 ^~~~~~~
echo '' > /build/build/intl/stamp.oST
```

(not on staging exactly but shouldn't be all that different? anyway fix looks good!)
