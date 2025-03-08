From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarab: Add version test
Date: Sat, 08 Mar 2025 15:01:18 +0000
Message-ID: <345209.c2708341768@nixpkgs.nixlore.dev>
In-Reply-To: <345209@nixpkgs.nixlore.dev>
References: <345209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345209#issuecomment-2708341768
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308150118.TnlvC-1rY6G95kPJhdyU2pil9f6vDHgZJjonf434DoI@z>

> That's overkill. You'll want `testers.testVersion` instead.

Good idea! But I can't get `tests.version = testers.testVersion { package = scarab; command = "Scarab --version";};` to work:

```
❯ nix-build -A scarab.tests
this derivation will be built:
  /nix/store/s8k6idm2naikpzrs0nb3msls0j2bzjsd-scarab-2.6.0.0-test-version.drv
building '/nix/store/s8k6idm2naikpzrs0nb3msls0j2bzjsd-scarab-2.6.0.0-test-version.drv'...
Scarab --version returned a non-zero exit code.
Unhandled exception. System.UnauthorizedAccessException: Access to the path '/homeless-shelter' is denied.
 ---> System.IO.IOException: Permission denied
   --- End of inner exception stack trace ---
   at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode)
   at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode)
   at System.IO.Directory.CreateDirectory(String path)
   at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option)
   at System.Environment.GetFolderPath(SpecialFolder folder, SpecialFolderOption option)
   at Scarab.Settings.get_ConfigPath() in /build/source/Scarab/Settings.cs:line 53
   at Scarab.Settings.GetOrCreateDirPath() in /build/source/Scarab/Settings.cs:line 71
   at Scarab.Program.SetupLogging() in /build/source/Scarab/Program.cs:line 55
   at Scarab.Program.Main(String[] args) in /build/source/Scarab/Program.cs:line 20
error: builder for '/nix/store/s8k6idm2naikpzrs0nb3msls0j2bzjsd-scarab-2.6.0.0-test-version.drv' failed with exit code 1;
```

What gives?
