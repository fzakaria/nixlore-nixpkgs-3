From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: init at 2.0.3
Date: Mon, 27 Feb 2017 06:39:28 +0000
Message-ID: <23229.rc103143362@nixpkgs.nixlore.dev>
In-Reply-To: <23229.patch.f54b52f962bf@nixpkgs.nixlore.dev>
References: <23229@nixpkgs.nixlore.dev> <23229.patch.f54b52f962bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23229#discussion_r103143362
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gede/build.patch b/pkgs/development/tools/misc/gede/build.patch
> @@ -0,0 +1,35 @@
> [...]
> + 
> +             print("Compiling (please wait)")
> +@@ -88,7 +88,7 @@
> +                 exit(1)
> +             try:
> +                 shutil.copyfile("gede", g_dest_path + "/bin/gede")
> +-                os.chmod(g_dest_path + "/bin/gede", 0775);
> ++                os.chmod(g_dest_path + "/bin/gede", 775);

The argument to chmod needs to be octal:
In python3 this is done by prefixing `0o`

```
 os.chmod(g_dest_path + "/bin/gede", 0o755)
```
