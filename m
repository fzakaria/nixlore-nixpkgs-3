From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user-units can't be easily enabled/disabled per user
Date: Mon, 09 Oct 2023 18:23:02 +0000
Message-ID: <21460.c1753458091@nixpkgs.nixlore.dev>
In-Reply-To: <21460@nixpkgs.nixlore.dev>
References: <21460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21460#issuecomment-1753458091
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running pipewire-pulse to provide the pulseaudio socket so `pulseaudio.systemWide` isn't an option (nor desirable).

This is not a general solution to this problem, but for this _specific_ use case, where you have a systemd service that you want to start on boot and run as a single specific user, you can just do something like:

```nix
systemd.services.taped.serviceConfig = {
  User = "multimedia";
  Group = "users";
};
```

I.e. don't use a user-unit at all, use a system unit that runs as that user. I've used this approach for both snapclient and calibre-server in the past. Depending on what taped does, you might also need to add some stuff to its `environment`.

This bug is primarily a problem when you want to declare a user-unit, and want to run it for >1, but not necessarily all, users, and/or want users to be able to manage it themselves using `systemctl enable`, neither of which are the case for you.
