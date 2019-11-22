From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwallet complain about pinetry not installed when trying to open it
Date: Fri, 22 Nov 2019 21:48:01 +0000
Message-ID: <73332.c557706889@nixpkgs.nixlore.dev>
In-Reply-To: <73332@nixpkgs.nixlore.dev>
References: <73332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73332#issuecomment-557706889
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dpaetzel, @Spass1966 the changes from https://github.com/NixOS/nixpkgs/pull/71095 should cause the systemd user `gpg-agent.service` unit to be configured with an appropriate `--pinentry-program` parameter - can you please check your `systemctl --user cat gpg-agent.service` output?

`gpg-agent.socket` should auto-activate that gpg agent, as soon as `gpg` looks for an agent, so it shouldn't start its own.

On top of that, @jtojnar proposed shipping a somewhat smarter wrapper than just a dumb `pinentry-curses` in https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-549274360, which will also honor `pinentry` from `$PATH`.

On top of fixing the situation from people not having enabled `programs.gnupg.agent.enable`, it should also improve the situation on non-NixOS, too, because it'll execute whatever pinentry is configured there.
