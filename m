From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mono: drop minor versions and upgrade to 5.16.0.220
Date: Sun, 23 Dec 2018 23:52:55 +0000
Message-ID: <52712.c449670573@nixpkgs.nixlore.dev>
In-Reply-To: <52712@nixpkgs.nixlore.dev>
References: <52712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52712#issuecomment-449670573
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @samueldr.

The patch no longer applies cleanly and while Mono builds without it, dependencies won't. Here's keepass:

```
        Program.cs(85,18): error CS0518: Predefined type 'System.Object' is not defined or imported
        Program.cs(87,18): error CS0518: Predefined type 'System.Boolean' is not defined or imported
        Program.cs(242,4): error CS0518: Predefined type 'System.Object' is not defined or imported
        Program.cs(242,4): error CS0246: The type or namespace name 'STAThreadAttribute' could not be found (are you missing a using directive or an assembly reference?)
        Program.cs(242,4): error CS0246: The type or namespace name 'STAThread' could not be found (are you missing a using directive or an assembly reference?)
        Program.cs(96,15): error CS0518: Predefined type 'System.Enum' is not defined or imported
        Program.cs(96,15): error CS0518: Predefined type 'System.Int32' is not defined or imported
        Program.cs(98,11): error CS0518: Predefined type 'System.Int32' is not defined or imported
        Program.cs(99,20): error CS0518: Predefined type 'System.Int32' is not defined or imported
        Program.cs(100,11): error CS0518: Predefined type 'System.Int32' is not defined or imported
        Program.cs(101,16): error CS0518: Predefined type 'System.Int32' is not defined or imported
        Program.cs(102,15): error CS0518: Predefined type 'System.Int32' is not defined or imported
        Program.cs(103,11): error CS0518: Predefined type 'System.Int32' is not defined or imported
        Program.cs(104,13): error CS0518: Predefined type 'System.Int32' is not defined or imported
        Program.cs(105,23): error CS0518: Predefined type 'System.Int32' is not defined or imported

         0 Warning(s)
         38850 Error(s)

Time Elapsed 00:00:11.3447710
builder for '/nix/store/yaivhykbv468mj8ramm0m3bbpmg5919b-keepass-2.40.drv' failed with exit code 1
error: build of '/nix/store/yaivhykbv468mj8ramm0m3bbpmg5919b-keepass-2.40.drv' failed
```

I'm giving up on the "reference assemblies" portion of @abbradar's patch :-(
