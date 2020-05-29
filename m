From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass: 2.40 -> 2.45
Date: Fri, 29 May 2020 05:23:57 +0000
Message-ID: <88157.rc432261635@nixpkgs.nixlore.dev>
In-Reply-To: <88157.patch.b44794deac74@nixpkgs.nixlore.dev>
References: <88157@nixpkgs.nixlore.dev> <88157.patch.b44794deac74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88157#discussion_r432261635
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepass/fix-paths.patch b/pkgs/applications/misc/keepass/fix-paths.patch
> @@ -11,10 +26,54 @@ index 7495a1c..4ef4727 100644
> [...]
>  --- a/KeePass/Util/ClipboardUtil.Unix.cs
>  +++ b/KeePass/Util/ClipboardUtil.Unix.cs
> +@@ -42,7 +42,7 @@ namespace KeePass.Util
> + 			// string strGtk = GtkGetString();
> + 			// if(strGtk != null) return strGtk;
> + 
> +-			return (NativeLib.RunConsoleApp("pbpaste", "-pboard general") ??
> ++			return (NativeLib.RunConsoleApp("@pbpaste@", "-pboard general") ??

This is never substituted, is it?
