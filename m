From: "dorianr666" <dorianr666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration not interpreted using perl
Date: Sat, 02 Feb 2019 06:01:33 +0000
Message-ID: <53672.c459938878@nixpkgs.nixlore.dev>
In-Reply-To: <53672@nixpkgs.nixlore.dev>
References: <53672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-459938878
X-GitHub-Login: dorianr666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I noticed that the `switch-to-configuration` script has very long hashbang line and did some testing. I found out that kernel `5.0.0-rc1` - `5.0.0-rc4` (newest at this moment) starts to fail to execute a script if its hashbang line is longer than exactly **128 bytes** (newline included).

Reproduction:
Run any kernel in range `5.0.0-rc1` - `5.0.0-rc4`.
Create file `script` containing:
`#!/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` (newline included)
Execute:
`$ chmod a+x script`
`$ ./script`
You'll get:
```
Failed to execute process './script'. Reason:
exec: Exec format error
The file './script' is marked as an executable but could not be run by the operating system.
```

Now remove one `a` from the hashbang line and run it again; you'll get the expected:
```
Failed to execute process './script'. Reason:
The file './script' specified the interpreter '/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa', which is not an executable command.
```

Running both variants of the script on kernel 4.20.5 throws only the second, expected, error. So this looks like userspace-breaking kernel regression, if it affects essential NixOS scripts. Not sure what kernel dev to contact so I'll leave that up to someone else.

PS: I'm using fish shell, error messages in bash may differ but the problem remains.
