From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration.pl:"reload user units" does not execute in user shell
Date: Tue, 18 Sep 2018 18:33:14 +0000
Message-ID: <46750.c422500593@nixpkgs.nixlore.dev>
In-Reply-To: <46750@nixpkgs.nixlore.dev>
References: <46750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46750#issuecomment-422500593
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27: But I don't know how to supply these flags to `su`. Because we use the `-s` flag to `su` to specify shell, and this for example doesn't work:
```
su -l etu -s "/run/current-system/sw/bin/bash --norc --noprofile" -c "XDG_RUNTIME_DIR=/run/user/1000 /run/current-system/sw/bin/systemctl --user daemon-reload"
```

It exits with the error:
```
Cannot execute /run/current-system/sw/bin/bash --norc --noprofile
```

It seems that `su` doesn't like me adding params to the shell that I'm specifying.
