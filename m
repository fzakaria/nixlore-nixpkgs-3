From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plugin "fancy" in Claws Mail is not working
Date: Sun, 13 Dec 2015 06:24:19 +0000
Message-ID: <10421.c164232466@nixpkgs.nixlore.dev>
In-Reply-To: <10421@nixpkgs.nixlore.dev>
References: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421#issuecomment-164232466
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works after removing `wrapGAppsHook` and adding

```
  postInstall = ''
    wrapProgram $out/bin/claws-mail \
      --prefix XDG_DATA_DIRS : "${shared_mime_info}/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"

    mkdir -p $out/share/applications
    cp claws-mail.desktop $out/share/applications
  '';
```
