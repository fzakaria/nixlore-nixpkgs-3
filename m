From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Fri, 05 May 2017 06:49:33 +0000
Message-ID: <24314.c299394887@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-299394887
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just created a new profile with fish as the login shell:

```nix
{ # configuration.nix
  users.extraUsers.fish = {
    isNormalUser = true;
    home = "/home/fish";
    shell = "/run/current-system/sw/bin/fish";
    uid = 1001;
  };
}
```

When I login into fish, I get the following warnings

```console
$ sudo -u fish -i
set: Warning: $PATH entry "/home/fish/bin" is not valid (No such file or directory)
set: Warning: $PATH entry "/home/fish/.nix-profile/sbin" is not valid (No such file or directory)
set: Warning: $PATH entry "/home/fish/.nix-profile/lib/kde4/libexec" is not valid (No such file or directory)
set: Warning: $PATH entry "/nix/var/nix/profiles/default/bin" is not valid (No such file or directory)
set: Warning: $PATH entry "/nix/var/nix/profiles/default/sbin" is not valid (No such file or directory)
set: Warning: $PATH entry "/nix/var/nix/profiles/default/lib/kde4/libexec" is not valid (No such file or directory)
set: Warning: $PATH entry "/run/current-system/sw/lib/kde4/libexec" is not valid (No such file or directory)
set: Tried to change the read-only variable “_”
```

Is there a easy way to get rid of these warnings? (Maybe checking if the directory exists). I will at least remove the kde4 related paths, as kde4 is gone.
