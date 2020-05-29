From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass: 2.40 -> 2.45
Date: Fri, 29 May 2020 05:24:08 +0000
Message-ID: <88157.rc432261686@nixpkgs.nixlore.dev>
In-Reply-To: <88157.patch.b44794deac74@nixpkgs.nixlore.dev>
References: <88157@nixpkgs.nixlore.dev> <88157.patch.b44794deac74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88157#discussion_r432261686
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepass/fix-paths.patch b/pkgs/applications/misc/keepass/fix-paths.patch
> @@ -11,10 +26,54 @@ index 7495a1c..4ef4727 100644
> [...]
> + 		}
> + 
> +@@ -50,7 +50,7 @@ namespace KeePass.Util
> + 		{
> + 			// if(GtkSetString(str)) return;
> + 
> +-			NativeLib.RunConsoleApp("pbcopy", "-pboard general", str);
> ++			NativeLib.RunConsoleApp("@pbcopy@", "-pboard general", str);

Neither is this.
