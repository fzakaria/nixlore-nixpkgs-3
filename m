From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: remmina not usable as SSH client
Date: Sat, 19 Feb 2022 23:58:11 +0000
Message-ID: <51897.c1046126923@nixpkgs.nixlore.dev>
In-Reply-To: <51897@nixpkgs.nixlore.dev>
References: <51897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51897#issuecomment-1046126923
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
i am new on nix and currently trying to setup a copy my current desktop in a vm with nix. 
so i came around this issue, as it got recently a label added, i hope that its not a nerco bump. 

Remmina is missing the ssh plugin as the compiler flags are disabling VTE.
See https://gitlab.com/Remmina/Remmina/-/blob/master/src/remmina_ssh_plugin.c#L41

So its needed to add vte as input for the build and change the build flag.

i did basically do the following override in my setup (flake), which results in a remmina binary which is capable to be used as ssh client

```
{ prev, vte }:

prev.remmina.overrideAttrs (oldAttrs: rec {
  cmakeFlags = oldAttrs.cmakeFlags ++ [
    "-DWITH_VTE=ON"
  ];
  buildInputs = oldAttrs.buildInputs ++ [
    vte
  ];
})
```
Changing the default package should just need the import for vte, adding the buildInput and swich to `-DWITH_VTE=ON`.

Sadly i am not yet to familiar with the contributing rules here for a PR i am just dropping that comment.

Other distributions use remmina with SSH/VTE enabled (checked ubuntu on work machine and archlinux on private) and upstream advertise support as SSH client directly on the [page](https://remmina.org/remmina-features/) it sounds reasonable to activate it on default.

Current packaging includes `libssh` for SFTP support, which still gets enabled even when VTE is OFF.
