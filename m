From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-built packages having issues running on fontconfig 2.13 distros
Date: Fri, 20 Mar 2020 09:22:00 +0000
Message-ID: <82983.c601603586@nixpkgs.nixlore.dev>
In-Reply-To: <82983@nixpkgs.nixlore.dev>
References: <82983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82983#issuecomment-601603586
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did check  chromium on channel `nixos-20.03beta687.16dd1df0817` and Chinese input worked for me with these I18N settings:

```
  i18n = {                                                                       
    defaultLocale = "zh_TW.UTF-8";                                               
    inputMethod = {                                                              
      enabled = "fcitx";                                                         
      fcitx.engines = with pkgs.fcitx-engines; [ libpinyin rime ];               
    };                                                                           
  };
```

Note: `fcitx-configtool` or some other tool to configure fcitx has to be run by the user to set up fcitx after installing it with the configuration above.
