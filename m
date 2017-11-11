From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: quote variables
Date: Sat, 11 Nov 2017 10:17:32 +0000
Message-ID: <31497.c343654582@nixpkgs.nixlore.dev>
In-Reply-To: <31497@nixpkgs.nixlore.dev>
References: <31497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31497#issuecomment-343654582
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent, thank you for the catch! To be honest I didn't know about `@Q` Bash feature before, it makes many things which I have in mind simpler.

Can you review this version? It passes my new [test](https://gist.github.com/abbradar/4233f2a8cf1a4747fe51160494d44cd7) for me with the following wrapper:

```
export FOO='ahaha $ \'
export BAR='ahaha $ \'
export BAZ='ahaha $ \'
export QUZ='ahaha $ \'
export FOO='bar '\''$baz'${FOO:+' '}$FOO
export BAR=$BAR${BAR:+'' ''}'bar '\''$baz'
export BAZ=$'test1\n test3\ntest4'${BAZ:+$}$BAZ
export QUZ=$QUZ${QUZ:+$}$'test1\n test3\ntest4'
```
