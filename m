From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: obfuscate stateVersion to discourage modification
Date: Sun, 23 Feb 2020 23:15:47 +0000
Message-ID: <80907.c590128332@nixpkgs.nixlore.dev>
In-Reply-To: <80907@nixpkgs.nixlore.dev>
References: <80907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80907#issuecomment-590128332
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Home Manager I just made the state version have an enum type, currently
```
type = types.enum [ "18.09" "19.03" "19.09" "20.03" ];
```
It doesn't fix the general problem but at least one would get a reasonable error message if one tries to put `unstable` or something like that there.

Another thing I've been contemplating is to write a file, `~/.local/share/home-manager/init-version` or something, on the first activation containing the value of `stateVersion` so that HM can detect any subsequent state version change. The activation could then fail unless you set an option `i.really.know.what.stateVersion.does = true`. But my impression is that people haven't been so confused about state version in HM so I haven't put any effort into this. Of course, it may very well be that there is wide spread confusion, just I am blissfully unaware 🙂
