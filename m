From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfmod: init at 0.9.1
Date: Thu, 03 Dec 2015 14:32:15 +0000
Message-ID: <11417.c161656550@nixpkgs.nixlore.dev>
In-Reply-To: <11417@nixpkgs.nixlore.dev>
References: <11417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11417#issuecomment-161656550
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pdfmod` is successfully built, but I get a run-time error when opening a file. The trace is given below. It may be an upstream bug, or a packaging issue, or a defect of my local environment (x86_64 fedora linux)?
```
Exception in Gtk# callback delegate
  Note: Applications can use GLib.ExceptionManager.UnhandledException to handle the exception.
GLib.GException: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: Method "GetIOR" with signature "" on interface "org.gnome.GConf" doesn't exist
)
  at GConf.Client.SetValue (System.String key, GConf.Value val) [0x00000] in <filename unknown>:0 
  at GConf.ClientBase.Set (System.String key, System.Object val) [0x00000] in <filename unknown>:0 
  at PdfMod.Core.Configuration.Set[String] (System.String key, System.String val) [0x00000] in <filename unknown>:0 
  at PdfMod.Core.Configuration.set_LastOpenFolder (System.String value) [0x00000] in <filename unknown>:0 
  at PdfMod.Gui.Client.LoadPath (System.String path, System.String suggestedFilename, System.Action finishedCallback) [0x00000] in <filename unknown>:0 
  at PdfMod.Core.Client.LoadPath (System.String path, System.String suggestedFilename) [0x00000] in <filename unknown>:0 
  at PdfMod.Core.Client.LoadPath (System.String path) [0x00000] in <filename unknown>:0 
  at PdfMod.Gui.Actions+<OnOpen>c__AnonStorey1.<>m__0 () [0x00000] in <filename unknown>:0 
  at PdfMod.Gui.Client+<RunIdle>c__AnonStorey4.<>m__0 () [0x00000] in <filename unknown>:0 
  at GLib.Idle+IdleProxy.Handler () [0x00000] in <filename unknown>:0 
   at GLib.ExceptionManager.RaiseUnhandledException(System.Exception e, Boolean is_terminal)
   at GLib.Idle+IdleProxy.Handler()
   at Gtk.Application.gtk_main()
   at Gtk.Application.Run()
   at PdfMod.Gui.Client..ctor(Boolean loadFiles)
   at PdfMod.PdfMod.Main(System.String[] args)
```
