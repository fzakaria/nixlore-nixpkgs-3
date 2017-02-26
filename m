From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New NixOS services not starting until a second switch in EC2 image
Date: Sun, 26 Feb 2017 14:38:55 +0000
Message-ID: <23121.c282560293@nixpkgs.nixlore.dev>
In-Reply-To: <23121@nixpkgs.nixlore.dev>
References: <23121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23121#issuecomment-282560293
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I investigated further.

New services typically get started up by `switch-to-configuration.pl` by firing up targets that want or require them. Those targets don't show up in the units being started messages because we filter them out to minimize noise.

In the case of `httpd`, its service definition has `wantedBy = [ "multi-user.target" ];`, so for `switch-to-configuration.pl` to start it up, we need that target to be in `%unitsToStart`. Unfortunately, the `amazon-init` service is starting early in the boot, before `multi-user.target` has activated. If we look at the top-level loop we use to determine which units to do what to, the whole piece of logic is wrapped in this:

```perl
    if (-e $prevUnitFile && ($state->{state} eq "active" || $state->{state} eq "activating")) {
```

Which means that `multi-user.target` doesn't get triggered by the `nixos-rebuild switch` invocation we make in `amazon-init`. Furthermore, it probably doesn't make sense to trigger `multi-user.target` from an earlier unit, but I don't know how to get `systemd` to start the service otherwise.
