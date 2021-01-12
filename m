From: "ChengCat" <ChengCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent dbus session changes break notifications with Dunst
Date: Tue, 12 Jan 2021 09:39:04 +0000
Message-ID: <88691.c758532891@nixpkgs.nixlore.dev>
In-Reply-To: <88691@nixpkgs.nixlore.dev>
References: <88691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88691#issuecomment-758532891
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this overlay as a temporary workaround:

```
self: super: {
  dunst = super.dunst.overrideAttrs (old: {
    postInstall = old.postInstall + ''
      sed -i 's/^SystemdService=.*$//' $out/share/dbus-1/services/org.knopwob.dunst.service
    '';
  });
}
```
