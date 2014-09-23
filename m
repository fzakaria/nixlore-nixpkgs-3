From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild / install-grub.pl broken in current master (may break upgrading between major NixOS releases)
Date: Tue, 23 Sep 2014 17:55:18 +0000
Message-ID: <4236.c56561684@nixpkgs.nixlore.dev>
In-Reply-To: <4236@nixpkgs.nixlore.dev>
References: <4236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4236#issuecomment-56561684
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what is going on. I booted a previous version, and it has the same error trying to install the current `master`. The error points at the '$version` assignment in this snippet:

```
my $curEntry = 0;
foreach my $link (@links) {
    last if $curEntry++ >= $configurationLimit;
    my $date = strftime("%F", localtime(lstat($link)->mtime));
    my $version =
        -e "$link/nixos-version"
        ? readFile("$link/nixos-version")
        : basename((glob(dirname(Cwd::abs_path("$link/kernel")) . "/lib/modules/*"))[0]);
    addEntry("NixOS - Configuration " . nrFromGen($link) . " ($date - $version)", $link);
}
```
