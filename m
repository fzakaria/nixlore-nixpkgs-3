From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numix-icon-theme-square: 18-02-16 -> 18.08.17
Date: Tue, 21 Aug 2018 00:37:39 +0000
Message-ID: <45390.c414509734@nixpkgs.nixlore.dev>
In-Reply-To: <45390@nixpkgs.nixlore.dev>
References: <45390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45390#issuecomment-414509734
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like another instance of #39308, probably due to case conflicts:

```
$ ls -l $(find | sort --ignore-case | uniq --ignore-case --repeated --all-repeated)
lrwxrwxrwx 1 nixbld nixbld   13 Jan  1  1970 ./Numix-Square/48/apps/AlphaPlot.svg -> alphaplot.svg
lrwxrwxrwx 1 nixbld nixbld   11 Jan  1  1970 ./Numix-Square/48/apps/Anatine.svg -> anatine.svg
lrwxrwxrwx 1 nixbld nixbld    8 Jan  1  1970 ./Numix-Square/48/apps/Babe.svg -> babe.svg
lrwxrwxrwx 1 nixbld nixbld   10 Jan  1  1970 ./Numix-Square/48/apps/Beaker.svg -> beaker.svg
lrwxrwxrwx 1 nixbld nixbld   11 Jan  1  1970 ./Numix-Square/48/apps/Blender.svg -> blender.svg
lrwxrwxrwx 1 nixbld nixbld    8 Jan  1  1970 ./Numix-Square/48/apps/Buka.svg -> buka.svg
lrwxrwxrwx 1 nixbld nixbld   15 Jan  1  1970 ./Numix-Square/48/apps/Caprine.svg -> fbmessenger.svg
lrwxrwxrwx 1 nixbld nixbld   13 Jan  1  1970 ./Numix-Square/48/apps/Cryptocat.svg -> cryptocat.svg
lrwxrwxrwx 1 nixbld nixbld   14 Jan  1  1970 ./Numix-Square/48/apps/DC++.svg -> dcplusplus.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./Numix-Square/48/apps/Darwinia.svg -> darwinia.svg
lrwxrwxrwx 1 nixbld nixbld   11 Jan  1  1970 ./Numix-Square/48/apps/Dropbox.svg -> dropbox.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./Numix-Square/48/apps/Evernote.svg -> evernote.svg
lrwxrwxrwx 1 nixbld nixbld    8 Jan  1  1970 ./Numix-Square/48/apps/Foto.svg -> foto.svg
lrwxrwxrwx 1 nixbld nixbld   16 Jan  1  1970 ./Numix-Square/48/apps/FoxitReader.svg -> foxit-reader.svg
lrwxrwxrwx 1 nixbld nixbld   24 Jan  1  1970 ./Numix-Square/48/apps/FreeTube.svg -> application-x-yarock.svg
lrwxrwxrwx 1 nixbld nixbld    9 Jan  1  1970 ./Numix-Square/48/apps/GMail-mail.google.com.svg -> gmail.svg
lrwxrwxrwx 1 nixbld nixbld   10 Jan  1  1970 ./Numix-Square/48/apps/Gitter.svg -> gitter.svg
lrwxrwxrwx 1 nixbld nixbld    9 Jan  1  1970 ./Numix-Square/48/apps/Gmail-mail.google.com.svg -> gmail.svg
lrwxrwxrwx 1 nixbld nixbld   13 Jan  1  1970 ./Numix-Square/48/apps/ImageJ.svg -> xdiagnose.svg
lrwxrwxrwx 1 nixbld nixbld   10 Jan  1  1970 ./Numix-Square/48/apps/JMeter.svg -> jmeter.svg
lrwxrwxrwx 1 nixbld nixbld   15 Jan  1  1970 ./Numix-Square/48/apps/JRomManager.svg -> jrommanager.svg
lrwxrwxrwx 1 nixbld nixbld   10 Jan  1  1970 ./Numix-Square/48/apps/Lector.svg -> lector.svg
lrwxrwxrwx 1 nixbld nixbld   11 Jan  1  1970 ./Numix-Square/48/apps/LinSSID.svg -> linssid.svg
lrwxrwxrwx 1 nixbld nixbld   13 Jan  1  1970 ./Numix-Square/48/apps/MediaElch.svg -> mediaelch.svg
lrwxrwxrwx 1 nixbld nixbld   17 Jan  1  1970 ./Numix-Square/48/apps/MediathekView.svg -> mediathekview.svg
lrwxrwxrwx 1 nixbld nixbld    8 Jan  1  1970 ./Numix-Square/48/apps/Micropolis.svg -> city.svg
lrwxrwxrwx 1 nixbld nixbld   13 Jan  1  1970 ./Numix-Square/48/apps/Nextcloud.svg -> nextcloud.svg
lrwxrwxrwx 1 nixbld nixbld   16 Jan  1  1970 ./Numix-Square/48/apps/OpenTodoList.svg -> opentodolist.svg
lrwxrwxrwx 1 nixbld nixbld    9 Jan  1  1970 ./Numix-Square/48/apps/PCSX2.svg -> pcsx2.svg
lrwxrwxrwx 1 nixbld nixbld   10 Jan  1  1970 ./Numix-Square/48/apps/Pencil.svg -> pencil.svg
lrwxrwxrwx 1 nixbld nixbld   15 Jan  1  1970 ./Numix-Square/48/apps/PlayOnLinux.svg -> playonlinux.svg
lrwxrwxrwx 1 nixbld nixbld    9 Jan  1  1970 ./Numix-Square/48/apps/Rcmdr.svg -> rcmdr.svg
lrwxrwxrwx 1 nixbld nixbld   13 Jan  1  1970 ./Numix-Square/48/apps/ScudCloud.svg -> scudcloud.svg
lrwxrwxrwx 1 nixbld nixbld   10 Jan  1  1970 ./Numix-Square/48/apps/Skifra.svg -> skifra.svg
lrwxrwxrwx 1 nixbld nixbld   10 Jan  1  1970 ./Numix-Square/48/apps/SoapUI.svg -> soapui.svg
lrwxrwxrwx 1 nixbld nixbld   13 Jan  1  1970 ./Numix-Square/48/apps/SpiderOak.svg -> spideroak.svg
lrwxrwxrwx 1 nixbld nixbld   18 Jan  1  1970 ./Numix-Square/48/apps/Spotify.svg -> spotify-client.svg
lrwxrwxrwx 1 nixbld nixbld   10 Jan  1  1970 ./Numix-Square/48/apps/Spring.svg -> spring.svg
lrwxrwxrwx 1 nixbld nixbld   14 Jan  1  1970 ./Numix-Square/48/apps/TeamViewer.svg -> teamviewer.svg
lrwxrwxrwx 1 nixbld nixbld    9 Jan  1  1970 ./Numix-Square/48/apps/Temps.svg -> temps.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./Numix-Square/48/apps/Terminal.svg -> terminal.svg
lrwxrwxrwx 1 nixbld nixbld   10 Jan  1  1970 ./Numix-Square/48/apps/Thunar.svg -> thunar.svg
lrwxrwxrwx 1 nixbld nixbld   13 Jan  1  1970 ./Numix-Square/48/apps/Tweetdeck.svg -> tweetdeck.svg
lrwxrwxrwx 1 nixbld nixbld   14 Jan  1  1970 ./Numix-Square/48/apps/Uberwriter.svg -> uberwriter.svg
lrwxrwxrwx 1 nixbld nixbld   14 Jan  1  1970 ./Numix-Square/48/apps/VBox.svg -> virtualbox.svg
lrwxrwxrwx 1 nixbld nixbld   14 Jan  1  1970 ./Numix-Square/48/apps/Vbox.svg -> virtualbox.svg
lrwxrwxrwx 1 nixbld nixbld   20 Jan  1  1970 ./Numix-Square/48/apps/WorldOfGoo.svg -> steam_icon_22000.svg
lrwxrwxrwx 1 nixbld nixbld   13 Jan  1  1970 ./Numix-Square/48/apps/Writefull.svg -> writefull.svg
lrwxrwxrwx 1 nixbld nixbld   14 Jan  1  1970 ./Numix-Square/48/apps/Wunderlist.svg -> wunderlist.svg
lrwxrwxrwx 1 nixbld nixbld    9 Jan  1  1970 ./Numix-Square/48/apps/XMind.svg -> xmind.svg
lrwxrwxrwx 1 nixbld nixbld   11 Jan  1  1970 ./Numix-Square/48/apps/YouTube-youtube.com.svg -> youtube.svg
lrwxrwxrwx 1 nixbld nixbld   11 Jan  1  1970 ./Numix-Square/48/apps/Youtube-youtube.com.svg -> youtube.svg
lrwxrwxrwx 1 nixbld nixbld   13 Jan  1  1970 ./Numix-Square/48/apps/ZeGrapher.svg -> zegrapher.svg
-rw-r--r-- 1 nixbld nixbld 2595 Jan  1  1970 ./Numix-Square/48/apps/alphaplot.svg
-rw-r--r-- 1 nixbld nixbld 3945 Jan  1  1970 ./Numix-Square/48/apps/anatine.svg
-rw-r--r-- 1 nixbld nixbld 2303 Jan  1  1970 ./Numix-Square/48/apps/babe.svg
-rw-r--r-- 1 nixbld nixbld 2461 Jan  1  1970 ./Numix-Square/48/apps/beaker.svg
-rw-r--r-- 1 nixbld nixbld 3701 Jan  1  1970 ./Numix-Square/48/apps/blender.svg
-rw-r--r-- 1 nixbld nixbld 2101 Jan  1  1970 ./Numix-Square/48/apps/buka.svg
lrwxrwxrwx 1 nixbld nixbld   15 Jan  1  1970 ./Numix-Square/48/apps/caprine.svg -> fbmessenger.svg
-rw-r--r-- 1 nixbld nixbld 2528 Jan  1  1970 ./Numix-Square/48/apps/cryptocat.svg
-rw-r--r-- 1 nixbld nixbld 2268 Jan  1  1970 ./Numix-Square/48/apps/darwinia.svg
lrwxrwxrwx 1 nixbld nixbld   14 Jan  1  1970 ./Numix-Square/48/apps/dc++.svg -> dcplusplus.svg
lrwxrwxrwx 1 nixbld nixbld   15 Jan  1  1970 ./Numix-Square/48/apps/display-im6.Q16.svg -> imagemagick.svg
lrwxrwxrwx 1 nixbld nixbld   15 Jan  1  1970 ./Numix-Square/48/apps/display-im6.q16.svg -> imagemagick.svg
-rw-r--r-- 1 nixbld nixbld 4111 Jan  1  1970 ./Numix-Square/48/apps/dropbox.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./Numix-Square/48/apps/eTube.svg -> minitube.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./Numix-Square/48/apps/etube.svg -> minitube.svg
-rw-r--r-- 1 nixbld nixbld 5636 Jan  1  1970 ./Numix-Square/48/apps/evernote.svg
lrwxrwxrwx 1 nixbld nixbld   18 Jan  1  1970 ./Numix-Square/48/apps/ffDiaporama.svg -> photofilmstrip.svg
lrwxrwxrwx 1 nixbld nixbld   18 Jan  1  1970 ./Numix-Square/48/apps/ffdiaporama.svg -> photofilmstrip.svg
-rw-r--r-- 1 nixbld nixbld 1871 Jan  1  1970 ./Numix-Square/48/apps/foto.svg
lrwxrwxrwx 1 nixbld nixbld   16 Jan  1  1970 ./Numix-Square/48/apps/foxitreader.svg -> foxit-reader.svg
lrwxrwxrwx 1 nixbld nixbld   24 Jan  1  1970 ./Numix-Square/48/apps/freetube.svg -> application-x-yarock.svg
lrwxrwxrwx 1 nixbld nixbld   10 Jan  1  1970 ./Numix-Square/48/apps/gCAD3D.svg -> gcad3d.svg
lrwxrwxrwx 1 nixbld nixbld    8 Jan  1  1970 ./Numix-Square/48/apps/gFTP.svg -> gftp.svg
lrwxrwxrwx 1 nixbld nixbld    8 Jan  1  1970 ./Numix-Square/48/apps/gSTM.svg -> gstm.svg
-rw-r--r-- 1 nixbld nixbld 1725 Jan  1  1970 ./Numix-Square/48/apps/gcad3d.svg
-rw-r--r-- 1 nixbld nixbld 3638 Jan  1  1970 ./Numix-Square/48/apps/gftp.svg
-rw-r--r-- 1 nixbld nixbld 2117 Jan  1  1970 ./Numix-Square/48/apps/gitter.svg
-rw-r--r-- 1 nixbld nixbld 2813 Jan  1  1970 ./Numix-Square/48/apps/gstm.svg
lrwxrwxrwx 1 nixbld nixbld   13 Jan  1  1970 ./Numix-Square/48/apps/imagej.svg -> xdiagnose.svg
-rw-r--r-- 1 nixbld nixbld 2419 Jan  1  1970 ./Numix-Square/48/apps/jmeter.svg
-rw-r--r-- 1 nixbld nixbld 1879 Jan  1  1970 ./Numix-Square/48/apps/jrommanager.svg
-rw-r--r-- 1 nixbld nixbld 1532 Jan  1  1970 ./Numix-Square/48/apps/lector.svg
-rw-r--r-- 1 nixbld nixbld 2098 Jan  1  1970 ./Numix-Square/48/apps/linssid.svg
lrwxrwxrwx 1 nixbld nixbld   15 Jan  1  1970 ./Numix-Square/48/apps/luckyBackup.svg -> luckybackup.svg
-rw-r--r-- 1 nixbld nixbld 1648 Jan  1  1970 ./Numix-Square/48/apps/luckybackup.svg
-rw-r--r-- 1 nixbld nixbld 4836 Jan  1  1970 ./Numix-Square/48/apps/mediaelch.svg
-rw-r--r-- 1 nixbld nixbld 3257 Jan  1  1970 ./Numix-Square/48/apps/mediathekview.svg
lrwxrwxrwx 1 nixbld nixbld    8 Jan  1  1970 ./Numix-Square/48/apps/micropolis.svg -> city.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./Numix-Square/48/apps/mintBackup.svg -> deja-dup.svg
lrwxrwxrwx 1 nixbld nixbld   30 Jan  1  1970 ./Numix-Square/48/apps/mintNanny.svg -> preferences-system-privacy.svg
lrwxrwxrwx 1 nixbld nixbld   26 Jan  1  1970 ./Numix-Square/48/apps/mintUpdate.svg -> system-software-update.svg
lrwxrwxrwx 1 nixbld nixbld   14 Jan  1  1970 ./Numix-Square/48/apps/mintUpload.svg -> mintupload.svg
lrwxrwxrwx 1 nixbld nixbld   25 Jan  1  1970 ./Numix-Square/48/apps/mintWelcome.svg -> distributor-logo-mint.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./Numix-Square/48/apps/mintbackup.svg -> deja-dup.svg
lrwxrwxrwx 1 nixbld nixbld   30 Jan  1  1970 ./Numix-Square/48/apps/mintnanny.svg -> preferences-system-privacy.svg
lrwxrwxrwx 1 nixbld nixbld   26 Jan  1  1970 ./Numix-Square/48/apps/mintupdate.svg -> system-software-update.svg
-rw-r--r-- 1 nixbld nixbld 2752 Jan  1  1970 ./Numix-Square/48/apps/mintupload.svg
lrwxrwxrwx 1 nixbld nixbld   25 Jan  1  1970 ./Numix-Square/48/apps/mintwelcome.svg -> distributor-logo-mint.svg
lrwxrwxrwx 1 nixbld nixbld   11 Jan  1  1970 ./Numix-Square/48/apps/net.bartkessels.SimpleConvert.svg -> gonvert.svg
lrwxrwxrwx 1 nixbld nixbld   11 Jan  1  1970 ./Numix-Square/48/apps/net.bartkessels.simpleconvert.svg -> gonvert.svg
-rw-r--r-- 1 nixbld nixbld 2210 Jan  1  1970 ./Numix-Square/48/apps/nextcloud.svg
-rw-r--r-- 1 nixbld nixbld 1696 Jan  1  1970 ./Numix-Square/48/apps/opentodolist.svg
lrwxrwxrwx 1 nixbld nixbld   10 Jan  1  1970 ./Numix-Square/48/apps/org.gnome.Bijiben.svg -> basket.svg
lrwxrwxrwx 1 nixbld nixbld   15 Jan  1  1970 ./Numix-Square/48/apps/org.gnome.Books.svg -> gnome-books.svg
lrwxrwxrwx 1 nixbld nixbld   16 Jan  1  1970 ./Numix-Square/48/apps/org.gnome.Clocks.svg -> gnome-clocks.svg
lrwxrwxrwx 1 nixbld nixbld   24 Jan  1  1970 ./Numix-Square/48/apps/org.gnome.FeedReader.svg -> internet-news-reader.svg
lrwxrwxrwx 1 nixbld nixbld   10 Jan  1  1970 ./Numix-Square/48/apps/org.gnome.bijiben.svg -> basket.svg
lrwxrwxrwx 1 nixbld nixbld   15 Jan  1  1970 ./Numix-Square/48/apps/org.gnome.books.svg -> gnome-books.svg
lrwxrwxrwx 1 nixbld nixbld   16 Jan  1  1970 ./Numix-Square/48/apps/org.gnome.clocks.svg -> gnome-clocks.svg
lrwxrwxrwx 1 nixbld nixbld   24 Jan  1  1970 ./Numix-Square/48/apps/org.gnome.feedreader.svg -> internet-news-reader.svg
-rw-r--r-- 1 nixbld nixbld 2230 Jan  1  1970 ./Numix-Square/48/apps/pcsx2.svg
-rw-r--r-- 1 nixbld nixbld 1892 Jan  1  1970 ./Numix-Square/48/apps/pencil.svg
-rw-r--r-- 1 nixbld nixbld 4037 Jan  1  1970 ./Numix-Square/48/apps/playonlinux.svg
lrwxrwxrwx 1 nixbld nixbld    8 Jan  1  1970 ./Numix-Square/48/apps/qTox.svg -> qtox.svg
-rw-r--r-- 1 nixbld nixbld 2311 Jan  1  1970 ./Numix-Square/48/apps/qtox.svg
-rw-r--r-- 1 nixbld nixbld 1895 Jan  1  1970 ./Numix-Square/48/apps/rcmdr.svg
-rw-r--r-- 1 nixbld nixbld 2959 Jan  1  1970 ./Numix-Square/48/apps/scudcloud.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./Numix-Square/48/apps/setBfree.svg -> setbfree.svg
-rw-r--r-- 1 nixbld nixbld 6772 Jan  1  1970 ./Numix-Square/48/apps/setbfree.svg
-rw-r--r-- 1 nixbld nixbld 4996 Jan  1  1970 ./Numix-Square/48/apps/skifra.svg
-rw-r--r-- 1 nixbld nixbld 2265 Jan  1  1970 ./Numix-Square/48/apps/soapui.svg
-rw-r--r-- 1 nixbld nixbld 3879 Jan  1  1970 ./Numix-Square/48/apps/spideroak.svg
lrwxrwxrwx 1 nixbld nixbld   18 Jan  1  1970 ./Numix-Square/48/apps/spotify.svg -> spotify-client.svg
-rw-r--r-- 1 nixbld nixbld 2412 Jan  1  1970 ./Numix-Square/48/apps/spring.svg
-rw-r--r-- 1 nixbld nixbld 2739 Jan  1  1970 ./Numix-Square/48/apps/teamviewer.svg
-rw-r--r-- 1 nixbld nixbld 4871 Jan  1  1970 ./Numix-Square/48/apps/temps.svg
-rw-r--r-- 1 nixbld nixbld 2393 Jan  1  1970 ./Numix-Square/48/apps/terminal.svg
-rw-r--r-- 1 nixbld nixbld 4323 Jan  1  1970 ./Numix-Square/48/apps/thunar.svg
-rw-r--r-- 1 nixbld nixbld 4872 Jan  1  1970 ./Numix-Square/48/apps/tweetdeck.svg
lrwxrwxrwx 1 nixbld nixbld    8 Jan  1  1970 ./Numix-Square/48/apps/uTox.svg -> utox.svg
-rw-r--r-- 1 nixbld nixbld 3300 Jan  1  1970 ./Numix-Square/48/apps/uberwriter.svg
-rw-r--r-- 1 nixbld nixbld 2311 Jan  1  1970 ./Numix-Square/48/apps/utox.svg
lrwxrwxrwx 1 nixbld nixbld   14 Jan  1  1970 ./Numix-Square/48/apps/vbox.svg -> virtualbox.svg
lrwxrwxrwx 1 nixbld nixbld   20 Jan  1  1970 ./Numix-Square/48/apps/worldofgoo.svg -> steam_icon_22000.svg
-rw-r--r-- 1 nixbld nixbld 2311 Jan  1  1970 ./Numix-Square/48/apps/writefull.svg
-rw-r--r-- 1 nixbld nixbld 1291 Jan  1  1970 ./Numix-Square/48/apps/wunderlist.svg
-rw-r--r-- 1 nixbld nixbld 4770 Jan  1  1970 ./Numix-Square/48/apps/xmind.svg
-rw-r--r-- 1 nixbld nixbld 9305 Jan  1  1970 ./Numix-Square/48/apps/zegrapher.svg
```
This is currently an issue for Darwin.

Fixed by restricting to linux platforms again.
