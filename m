From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch --upgrade goes to tty1
Date: Fri, 11 May 2018 17:32:32 +0000
Message-ID: <39791.c388432140@nixpkgs.nixlore.dev>
In-Reply-To: <39791@nixpkgs.nixlore.dev>
References: <39791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39791#issuecomment-388432140
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've managed to find the reason for this.

Due to an upstream change that removed the `system.slice` unit file (https://github.com/systemd/systemd/commit/d8e5a9338278d6602a0c552f01f298771a384798), `switch-to-configuration.pl` was stopping `system.slice`:

```perl
[...]
    if (-e $prevUnitFile && ($state->{state} eq "active" || $state->{state} eq "activating")) {
        if (! -e $newUnitFile || abs_path($newUnitFile) eq "/dev/null") {
            my $unitInfo = parseUnit($prevUnitFile);
            $unitsToStop{$unit} = 1 if boolIsTrue($unitInfo->{'X-StopOnRemoval'} // "yes");
        }
[...]
```

This is unfortunate but at least it means that this won't happen again.
