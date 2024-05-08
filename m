From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beep: can not open device
Date: Wed, 08 May 2024 12:36:31 +0000
Message-ID: <31112.c2100481949@nixpkgs.nixlore.dev>
In-Reply-To: <31112@nixpkgs.nixlore.dev>
References: <31112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31112#issuecomment-2100481949
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the advice given [here](https://github.com/spkr-beep/beep/blob/master/PERMISSIONS.md#all-other-users) I was able to make `beep` work on a headless machine where I ssh into:
```nix
let
  beepGroup = "beep";
in
{
  users.users.<my-user> = {
    ...
    extraGroups = [ ...  beepGroup ];
    packages = with pkgs; [
      beep
    ];
  };
 
 # Make sure the group itself exists at all.
  users.groups = {
    "${beepGroup}" = { };
  };

  services.udev.extraRules = ''
    # Add write access to the PC speaker for the "${beepGroup}" group
    ACTION=="add", SUBSYSTEM=="input", ATTRS{name}=="PC Speaker", ENV{DEVNAME}!="", RUN+="${pkgs.acl}/bin/setfacl -m g:${beepGroup}:w '$env{DEVNAME}'"
  '';


```
EDIT: ` modprobe pcspkr ` is necessary, too.
