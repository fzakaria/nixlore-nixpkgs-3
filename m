From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat-engine: init at 7.7.3.1
Date: Sat, 05 Sep 2026 16:52:43 +0000
Message-ID: <560244.c5553324641@nixpkgs.nixlore.dev>
In-Reply-To: <560244@nixpkgs.nixlore.dev>
References: <560244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560244#issuecomment-5553324641
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260905165243.LOLG3r1CoCjlIO51RNJV5GT22fsylrpMvF-_LKCXe2Q@z>

> [If any of this is true](https://reddit.com/r/linux_gaming/comments/1tzpfk9/cheat_engine_77_is_out_with_native_linux_support/oqdwrbv/?context=3#oqdwrbv), then we probably don't want it in nixpkgs. Do you know if this is (still?) the case? If so, is it possible to trigger this with the nix package?
> 
> From a quick glance, the package looks good overall.

I didn't see any of those behaviors and I also don't see any of the lua scripts the reddit thread mentions:
```
❯ fd --glob '*.lua' CheatEngineLinux771
CheatEngineLinux771/Extensions/AITools/aibase.lua
CheatEngineLinux771/Extensions/AITools/tools/aitools.lua
CheatEngineLinux771/Extensions/ControllerMode/controllermode.lua
CheatEngineLinux771/Extensions/ControllerMode/opentabledialog.lua
CheatEngineLinux771/Extensions/ControllerMode/steamspawnkeyboard.lua
CheatEngineLinux771/Extensions/UETools/UEInfoScanner.LUA
CheatEngineLinux771/Extensions/UETools/UEInfoStructureDissect.LUA
CheatEngineLinux771/autorun/AddToNewGroup.LUA
CheatEngineLinux771/autorun/DotNetInfoStaticsDialog.lua
CheatEngineLinux771/autorun/DotNetInject.lua
CheatEngineLinux771/autorun/DotNetInterface.lua
CheatEngineLinux771/autorun/MethodInvokeDialog.lua
CheatEngineLinux771/autorun/Protonlauncher.lua
CheatEngineLinux771/autorun/SpeedhackV3.lua
CheatEngineLinux771/autorun/affinity.lua
CheatEngineLinux771/autorun/autosave.LUA
CheatEngineLinux771/autorun/bigendian.lua
CheatEngineLinux771/autorun/bigendianlinux.lua
CheatEngineLinux771/autorun/bigendianmac.lua
CheatEngineLinux771/autorun/celib.lua
CheatEngineLinux771/autorun/ceshare/ceshare_account.lua
CheatEngineLinux771/autorun/ceshare/ceshare_comments.lua
CheatEngineLinux771/autorun/ceshare/ceshare_fulltablelist.lua
CheatEngineLinux771/autorun/ceshare/ceshare_permissions.lua
CheatEngineLinux771/autorun/ceshare/ceshare_processlistextention.lua
CheatEngineLinux771/autorun/ceshare/ceshare_publish.lua
CheatEngineLinux771/autorun/ceshare/ceshare_querycheats.lua
CheatEngineLinux771/autorun/ceshare/ceshare_requests.lua
CheatEngineLinux771/autorun/ceshare.lua
CheatEngineLinux771/autorun/copytoclipboardastext.lua
CheatEngineLinux771/autorun/cpuid.lua
CheatEngineLinux771/autorun/dotnetinfo.lua
CheatEngineLinux771/autorun/dotnetinfoCreateInstanceDialog.lua
CheatEngineLinux771/autorun/dotnetpatch.lua
CheatEngineLinux771/autorun/dotnetsearch.lua
CheatEngineLinux771/autorun/headerconvert.lua
CheatEngineLinux771/autorun/internalTypes.lua
CheatEngineLinux771/autorun/luasymbols.lua
CheatEngineLinux771/autorun/modulelistscan.lua
CheatEngineLinux771/autorun/monoscript.lua
CheatEngineLinux771/autorun/newdefaulttemplates.lua
CheatEngineLinux771/autorun/patchscan.lua
CheatEngineLinux771/autorun/preparecheader aa command.lua
CheatEngineLinux771/autorun/pseudocode.lua
CheatEngineLinux771/autorun/pseudocodediagram.lua
CheatEngineLinux771/autorun/rtit_parser.lua
CheatEngineLinux771/autorun/savesession.lua
CheatEngineLinux771/autorun/server.lua
CheatEngineLinux771/autorun/splitscanintonewtab.lua
CheatEngineLinux771/autorun/structureExportToCHeader.lua
CheatEngineLinux771/autorun/threadsafegui.lua
CheatEngineLinux771/autorun/ultimap2.lua
CheatEngineLinux771/autorun/versioncheck.lua
CheatEngineLinux771/autorun/xml/xmlSimple.lua
CheatEngineLinux771/autorun/zip/zipparser.LUA
CheatEngineLinux771/defines.lua
CheatEngineLinux771/lua/forEachForm.lua
CheatEngineLinux771/lua/json.lua
CheatEngineLinux771/lua/wineOnLinuxPipe2Socket.lua
CheatEngineLinux771/main.lua
```

The linux version also does not contain a setup script / installer at all, so that might be different.
