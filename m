From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: 5.1.2 -> 5.1.4
Date: Sat, 12 Oct 2019 22:56:52 +0000
Message-ID: <69584.rc334256053@nixpkgs.nixlore.dev>
In-Reply-To: <69584@nixpkgs.nixlore.dev>
References: <69584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69584#discussion_r334256053
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/kicad-ngspice.patch b/pkgs/applications/science/electronics/kicad/kicad-ngspice.patch
> @@ -0,0 +1,24 @@
> [...]
> +     const vector<string> dllPaths = { "", "/mingw64/bin", "/mingw32/bin" };
> +@@ -303,6 +303,10 @@ void NGSPICE::init_dll()
> +         wxFileName( stdPaths.GetExecutablePath() ).GetPath() + "/../../../../../Contents/PlugIns/sim"
> +     };
> + #endif /* __WXMAC__ */
> ++#ifdef __LINUX__
> ++    wxFileName dllFile( "", "libngspice.so" );
> ++    const vector<string> dllPaths = { "", "__NIX_STORE_LIBNGSPICE_PATH__" };

I have a suspicion this patch does nothing for you. You did not include a bit from https://github.com/NixOS/nixpkgs/issues/63798#issuecomment-539872139 that would actually substitute the __NIX_STORE_LIBNGSPICE_PATH__ with some actual path.
