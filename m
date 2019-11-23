From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwallet complain about pinetry not installed when trying to open it
Date: Sat, 23 Nov 2019 14:27:56 +0000
Message-ID: <73332.c557802264@nixpkgs.nixlore.dev>
In-Reply-To: <73332@nixpkgs.nixlore.dev>
References: <73332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73332#issuecomment-557802264
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you please check your systemctl --user cat gpg-agent.service output?

Indeed, there is
```
ExecStart=/nix/store/…gnupg-2.2.17/bin/gpg-agent --supervised --pinentry-program /nix/store/…pinentry-1.1.0-gnome3/bin/pinentry
```

Based on that, it should have _just worked_™? But it didn't! What did I do wrong? I might have had `gnupg` installed via `environment.systemPackages` and not enabled `programs.gnupg.agent.enable` but I'm not sure about that anymore.
