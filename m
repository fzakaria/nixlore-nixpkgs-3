From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timedated can't start because of missing /etc/localtime
Date: Wed, 04 Sep 2019 14:11:03 +0000
Message-ID: <67673.c527918551@nixpkgs.nixlore.dev>
In-Reply-To: <67673@nixpkgs.nixlore.dev>
References: <67673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67673#issuecomment-527918551
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Now the service starts, but there's no useful log message and the time zone stays the same, even after a reboot (that is, /etc/localtime doesn't change). Should I report this as a separate issue, or continue this one?

The relevant logs:

```text
$ journalctl --boot --output=cat --unit geoclue.service
Starting Location Lookup Service...
Started Location Lookup Service.
$ journalctl --boot --output=cat --unit systemd-timedated.service
Starting Time & Date Service...
Started Time & Date Service.
```

[Ping @michaelpj](https://unix.stackexchange.com/questions/538956/how-to-fix-nixos-localtime-service?noredirect=1#comment1000190_538956)
