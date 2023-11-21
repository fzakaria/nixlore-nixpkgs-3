From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to package Manager.io
Date: Tue, 21 Nov 2023 21:54:03 +0000
Message-ID: <30926.c1821759114@nixpkgs.nixlore.dev>
In-Reply-To: <30926@nixpkgs.nixlore.dev>
References: <30926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30926#issuecomment-1821759114
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent attempt!

```
»» ~/Downloads
 ♖ nix-shell -p appimage-run                              ⚡(master) pts/3 8:49:28

[nix-shell:~/Downloads]$ appimage-run ./Manager-linux-x64.AppImage 
Uncompress Manager-linux-x64.AppImage of type 02 @ offset 594264
[===================================================================|] 863/863 100%
Manager-linux-x64.AppImage is now installed in /home/cmcdragonkai/.cache/appimage-run/a31f1a257d112e75841c6aa6a86cab75f3f18bcf39a34583bb97295049c9653d
Process terminated. Couldn't find a valid ICU package installed on the system. Please install libicu (or icu-libs) using your package manager and try again. Alternatively you can set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support. Please see https://aka.ms/dotnet-missing-libicu for more information.
   at System.Environment.FailFast(System.String)
   at System.Globalization.GlobalizationMode+Settings..cctor()
   at System.Globalization.CultureData.CreateCultureWithInvariantData()
   at System.Globalization.CultureData.get_Invariant()
   at System.Globalization.CultureData.GetCultureData(System.String, Boolean)
   at System.Globalization.CultureInfo..ctor(System.String, Boolean)
   at System.Reflection.AssemblyName..ctor(System.Reflection.NativeAssemblyNameParts*)
   at System.RuntimeTypeHandle.GetTypeByName(System.String, Boolean, Boolean, System.Runtime.CompilerServices.StackCrawlMarkHandle, System.Runtime.CompilerServices.ObjectHandleOnStack, System.Runtime.CompilerServices.ObjectHandleOnStack, System.Runtime.CompilerServices.ObjectHandleOnStack)
   at System.RuntimeTypeHandle.GetTypeByName(System.String, Boolean, Boolean, System.Threading.StackCrawlMark ByRef, System.Runtime.Loader.AssemblyLoadContext)
   at System.Type.GetType(System.String)
   at Eto.OperatingSystemPlatform..ctor()
   at Eto.EtoEnvironment.get_Platform()
   at Eto.Platform.get_Detect()
   at Eto.Forms.Application..ctor()
   at ManagerDesktop.Program.Main(System.String[])
/home/cmcdragonkai/.cache/appimage-run/a31f1a257d112e75841c6aa6a86cab75f3f18bcf39a34583bb97295049c9653d/AppRun: line 4:    72 Aborted                 (core dumped) ${HERE}/opt/manager/ManagerDesktop
```

How does one use `appimage-run` with additional libraries? I think I already know about `icu` above.
