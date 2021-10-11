From: "dylanowen" <dylanowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Mon, 11 Oct 2021 04:23:46 +0000
Message-ID: <47764.c939670049@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-939670049
X-GitHub-Login: dylanowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I haven't been able to figure out how types are attached besides [this post.](https://unix.stackexchange.com/questions/240566/what-is-wrong-with-these-xkb-rules-files/355404#355404) But I was attempting to try your suggestion of overwriting the `complete` types file using this
```nix
services.xserver.extraLayouts.complete = {
   description = "Complete types override";
   languages = [ "eng" ];
   typesFile = ./keyboard/complete.xkb;
  };
```
and I ran into this error:
```shell
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/1c1r48qa0m23vr9jy8sm0dc04vv14dak-coreutils-8.32/bin/mkdir -p '/nix/store/xlqwv7waszd0f8xk651jfrml4fw2301b-xkeyboard-config-2.31/share/X11/xkb/compat'
 /nix/store/1c1r48qa0m23vr9jy8sm0dc04vv14dak-coreutils-8.32/bin/install -c -m 644 complete accessx basic caps complete iso9995 japan ledcaps ledcompose lednum ledscroll level5 misc mousekeys olpc pc pc98 xfree86 xtest README '/nix/store/xlqwv7waszd0f8xk651jfrml4fw2301b-xkeyboard-config-2.31/share/X11/xkb/compat'
/nix/store/1c1r48qa0m23vr9jy8sm0dc04vv14dak-coreutils-8.32/bin/install: will not overwrite just-created '/nix/store/xlqwv7waszd0f8xk651jfrml4fw2301b-xkeyboard-config-2.31/share/X11/xkb/compat/complete' with 'complete'
```
Should we reverse the check in this line https://github.com/NixOS/nixpkgs/blob/a78925d568e884da7e7812bed09e02c750e8d3b0/pkgs/servers/x11/xorg/overrides.nix#L506 so that we're adding our types to our Makefiles if they don't already exist? My assumption of what was happening was that the makefile was ending up with duplicates of the `complete` line in the `_DATA` section. Also should we only be adding files to the `_DATA` section if they were configured? I believe right now we'd be putting files in the `_DATA` section that don't exist.
