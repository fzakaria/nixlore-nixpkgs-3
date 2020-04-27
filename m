From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set default browser in Plasma 5 (possible general problem with mimetypes)
Date: Mon, 27 Apr 2020 21:18:02 +0000
Message-ID: <86137.c620240033@nixpkgs.nixlore.dev>
In-Reply-To: <86137@nixpkgs.nixlore.dev>
References: <86137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86137#issuecomment-620240033
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Manually going to the application settings and setting Firefox as the default doesn't change this. The nixos-manual script does the following to open it in the proper application in any DE

It looks like the "Default Applications" section only effects http/https schema. For html files, you need to select "File Associations" -> "text/html" -> "Application Preference Order".

![image](https://user-images.githubusercontent.com/19036/80417184-f1b91080-889a-11ea-9f5c-ee7c08c3d920.png)

It looks like the relevant value here is "InitialPreference" in the desktop file. This is InitialPreference=9 in kate but InitialPreference=1 by default. We could patch Firefox to increase this value or patch kate and kwrite to decrease their values. Relevant values:

```
mbauer@dellbook:~ $ grep -nRH '^InitialPreference=' /run/current-system/sw/share/applications
/run/current-system/sw/share/applications/okularApplication_mobi.desktop:166:InitialPreference=1
/run/current-system/sw/share/applications/org.kde.dolphin.desktop:102:InitialPreference=10
/run/current-system/sw/share/applications/okularApplication_ghostview.desktop:165:InitialPreference=7
/run/current-system/sw/share/applications/org.kde.k3b.desktop:189:InitialPreference=5
/run/current-system/sw/share/applications/org.kde.okular.desktop:165:InitialPreference=7
/run/current-system/sw/share/applications/kfmclient_dir.desktop:9:InitialPreference=9
/run/current-system/sw/share/applications/org.kde.mobile.okular_dvi.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/org.kde.mobile.okular_xps.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/org.kde.knetattach.desktop:177:InitialPreference=6
/run/current-system/sw/share/applications/org.kde.kwalletmanager5.desktop:156:InitialPreference=6
/run/current-system/sw/share/applications/org.kde.mobile.okular_plucker.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/kfmclient_war.desktop:7:InitialPreference=9
/run/current-system/sw/share/applications/org.kde.mobile.okular_pdf.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/org.kde.mobile.okular_md.desktop:156:InitialPreference=2
/run/current-system/sw/share/applications/org.kde.mobile.okular_fb.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/okularApplication_fax.desktop:165:InitialPreference=1
/run/current-system/sw/share/applications/okularApplication_ooo.desktop:165:InitialPreference=2
/run/current-system/sw/share/applications/okularApplication_txt.desktop:165:InitialPreference=3
/run/current-system/sw/share/applications/org.kde.mobile.okular_tiff.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/okularApplication_xps.desktop:165:InitialPreference=7
/run/current-system/sw/share/applications/okularApplication_dvi.desktop:165:InitialPreference=7
/run/current-system/sw/share/applications/okularApplication_comicbook.desktop:165:InitialPreference=7
/run/current-system/sw/share/applications/okularApplication_fb.desktop:165:InitialPreference=7
/run/current-system/sw/share/applications/org.kde.mobile.okular_chm.desktop:156:InitialPreference=2
/run/current-system/sw/share/applications/org.kde.mobile.okular_comicbook.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/org.kde.mobile.okular_fax.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/okularApplication_chm.desktop:165:InitialPreference=3
/run/current-system/sw/share/applications/okularApplication_pdf.desktop:165:InitialPreference=8
/run/current-system/sw/share/applications/okularApplication_tiff.desktop:165:InitialPreference=1
/run/current-system/sw/share/applications/org.kde.kmail2.desktop:196:InitialPreference=10
/run/current-system/sw/share/applications/plasma-windowed.desktop:94:InitialPreference=1
/run/current-system/sw/share/applications/kfmclient_html.desktop:7:InitialPreference=9
/run/current-system/sw/share/applications/org.kde.mobile.okular_ghostview.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/org.kde.kate.desktop:176:InitialPreference=9
/run/current-system/sw/share/applications/okularApplication_djvu.desktop:165:InitialPreference=7
/run/current-system/sw/share/applications/org.kde.ark.desktop:156:InitialPreference=3
/run/current-system/sw/share/applications/org.kde.mobile.okular_epub.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/org.kde.kwrite.desktop:169:InitialPreference=8
/run/current-system/sw/share/applications/kfmclient.desktop:7:InitialPreference=9
/run/current-system/sw/share/applications/okularApplication_epub.desktop:165:InitialPreference=1
/run/current-system/sw/share/applications/org.kde.mobile.okular_txt.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/org.kde.gwenview.desktop:195:InitialPreference=8
/run/current-system/sw/share/applications/org.kde.mobile.okular_djvu.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/okularApplication_kimgio.desktop:165:InitialPreference=1
/run/current-system/sw/share/applications/okularApplication_md.desktop:165:InitialPreference=7
/run/current-system/sw/share/applications/okularApplication_plucker.desktop:165:InitialPreference=7
/run/current-system/sw/share/applications/org.kde.kmail-refresh-settings.desktop:80:InitialPreference=10
/run/current-system/sw/share/applications/org.kde.mobile.okular_mobi.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/org.kde.mobile.okular_kimgio.desktop:157:InitialPreference=2
/run/current-system/sw/share/applications/org.kde.kfontview.desktop:186:InitialPreference=1
/run/current-system/sw/share/applications/org.kde.mobile.okular_ooo.desktop:157:InitialPreference=2
```
