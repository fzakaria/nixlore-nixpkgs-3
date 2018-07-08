From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: set qt plugin paths in wrapper
Date: Sun, 08 Jul 2018 22:02:29 +0000
Message-ID: <43149.c403320716@nixpkgs.nixlore.dev>
In-Reply-To: <43149@nixpkgs.nixlore.dev>
References: <43149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43149#issuecomment-403320716
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zoom runs now, but doesn't show GUI. Like, at all, nothing except console output.

I've used debug build (https://ota.zoom.us/Linux/64bit/zoom_withlog_latest_x86_64.tar.xz) and cleared my `~/.zoom`. This is the log
```
zoom started.
[17088:41208873:07-09/00:51:02.838:ERROR:CmmFileName_linux.cc(18)] CreateFolder:/home/danbst/.zoom
[17088:41208873:07-09/00:51:02.886:ERROR:CmmFileName_linux.cc(18)] CreateFolder:/home/danbst/.zoom/data
[17088:41208873:07-09/00:51:02.905:ERROR:zKeyValueTable.cpp(135)] [CZoomKeyValueTable::AttachDB] search table sql failed and create table.
[17088:41208873:07-09/00:51:02.913:ERROR:zKeyValueTable.cpp(135)] [CZoomKeyValueTable::AttachDB] search table sql failed and create table.
[17088:41208873:07-09/00:51:02.918:ERROR:zUserAccountTable.cpp(180)] [CZoomUserAccountTable::NotifyDBNeedUpgrade] search table sql failed.
[17088:41208873:07-09/00:51:02.959:ERROR:zClientActionTable.cpp(54)] [CZoomClientActionTable::AttachDB] search table sql failed.
[17088:41208873:07-09/00:51:02.990:ERROR:zDataEventListeners.cpp(207)] [CZoomDataEventListners::NotifyCreateTable] failed for: 54462256
[17088:41208873:07-09/00:51:02.990:ERROR:zDataEventListeners.cpp(207)] [CZoomDataEventListners::NotifyCreateTable] failed for: 54462704
[17088:41208873:07-09/00:51:03.028:ERROR:zDataEventListeners.cpp(207)] [CZoomDataEventListners::NotifyCreateTable] failed for: 54465664
[17088:41208873:07-09/00:51:03.042:ERROR:zDataEventListeners.cpp(207)] [CZoomDataEventListners::NotifyCreateTable] failed for: 54462256
[17088:41208873:07-09/00:51:03.042:ERROR:zDataEventListeners.cpp(207)] [CZoomDataEventListners::NotifyCreateTable] failed for: 54465664
[17088:41208873:07-09/00:51:03.065:ERROR:zUserAccountTable.cpp(180)] [CZoomUserAccountTable::NotifyDBNeedUpgrade] search table sql failed.
[CZPClientLogMgr::LogClientEnvironment] [MacAddr: 54:13:79:91:A6:8F][client: Linux][OS: NixOS 18.09.pre.5da8543 (Jellyfish)][Hardware: CPU Core:2 Frenquency:2.5 G Memory size:15951MB CPU Brand:Intel(R) Core(TM) i5-7200U CPU @ 2.50GHz GPU Brand:][Req ID: ]
[17088:41208873:07-09/00:51:03.145:ERROR:PTApp.cc(562)] [CSBPTAppModuleClient::HandleUrlAction] Failed to parse action for error:4
Linux Client Version is 2.2.128200.0702
QSG_RENDER_LOOP is
XDG_CURRENT_DESKTOP = GNOME;   GDMSESSION = gnome3
Graphics Card Info:: 00:02.0 VGA compatible controller: Intel Corporation HD Graphics 620 (rev 02)
Zoom package arch is 64bit, runing OS arch is x86_64
AppIconMgr::systemDesktopName log Desktop Name: gnome3
[17088:41208873:07-09/00:51:03.498:ERROR:ZoomDiskIORequest.cpp(78)] [DiskIOReq_SimpleReadAll::ProcessJob] Failed to open file:/home/danbst/.zoom/data/zmonitorlog.bin System Error:2
[17088:41208873:07-09/00:51:03.704:ERROR:CmmAudioSessionMgr.cpp(4944)] [CmmAudioSessionMgr::InitAuidoObj()] m_bEnableStereo:0IsUseOriginalSound:0
[17088:41208873:07-09/00:51:04.232:ERROR:SBAutoUpgradeModuleClient.cc(74)] [CSBAutoUpgradeModuleClient::CheckUpdateResponse] state is: 0
[17088:41208873:07-09/00:51:04.232:ERROR:ZAUResponseContent.cpp(61)] [CAUResponseContent::Parse] Miss key or value. [key=Installer-name][value=
[17088:41208873:07-09/00:51:04.232:ERROR:ZAUResponseContent.cpp(61)] [CAUResponseContent::Parse] Miss key or value. [key=ahcab-name][value=
[17088:41208873:07-09/00:51:04.232:ERROR:ZAUResponseContent.cpp(61)] [CAUResponseContent::Parse] Miss key or value. [key=sipcab-name][value=
[17088:41208873:07-09/00:51:04.232:ERROR:ZAUResponseContent.cpp(61)] [CAUResponseContent::Parse] Miss key or value. [key=codesnippet-name][value=
[17088:41208873:07-09/00:51:04.232:ERROR:ZAUResponseContent.cpp(61)] [CAUResponseContent::Parse] Miss key or value. [key=fullcab-name][value=
[17088:41208873:07-09/00:51:04.232:ERROR:ZAUResponseContent.cpp(61)] [CAUResponseContent::Parse] Miss key or value. [key=Package32-name][value=
```

The only difference in output with previous Zoom version is that line:
```
Graphics Card Info:: 00:02.0 VGA compatible controller: Intel Corporation HD Graphics 620 (rev 02)
```
previously it was
```
Graphics Card Info::
```

If this is because of some drivers issue, then the question - why it worked before?
