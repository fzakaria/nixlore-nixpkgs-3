From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcvideocacher: 2026.5.2 -> 2026.12.13
Date: Sat, 18 Jul 2026 13:20:45 +0000
Message-ID: <542092.c5011409072@nixpkgs.nixlore.dev>
In-Reply-To: <542092@nixpkgs.nixlore.dev>
References: <542092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542092#issuecomment-5011409072
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260718132045.gePyqEledF7EGg9zRrbvb5jHHVVEme3Lrsc37Bbe8yY@z>

It works, however it seems to be trying something new, which is broken on NixOS.
```
[01:19:09 ERR Core] Unobserved task exception
System.AggregateException: A Task's exception(s) were not observed either by Waiting on the Task or accessing its Exception property. As a result, the unobserved exception was rethrown by the finalizer thread. (Read-only file system : '/nix/store/z2ki2bycdi5addaj7a76dch768igskii-vrcvideocacher-2026.7.2/lib/vrcvideocacher/manifest.vrmanifest')
 ---> System.IO.IOException: Read-only file system : '/nix/store/z2ki2bycdi5addaj7a76dch768igskii-vrcvideocacher-2026.7.2/lib/vrcvideocacher/manifest.vrmanifest'
   at Interop.ThrowExceptionForIoErrno(ErrorInfo errorInfo, String path, Boolean isDirError)
   at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String path, OpenFlags flags, Int32 mode, Boolean failForSymlink, Boolean& wasSymlink, Func`4 createOpenException)
   at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, UnixFileMode openPermissions, Int64& fileLength, UnixFileMode& filePermissions, Boolean failForSymlink, Boolean& wasSymlink, Func`4 createOpenException)
   at System.IO.Strategies.OSFileStreamStrategy..ctor(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Nullable`1 unixCreateMode)
   at System.IO.FileStream..ctor(String path, FileMode mode, FileAccess access, FileShare share, Int32 bufferSize, FileOptions options, Int64 preallocationSize)
   at System.IO.File.Create(String path)
   at VRCVideoCacher.Services.OpenVRService.<>c__DisplayClass1_0.<<Start>b__0>d.MoveNext() in /build/source/VRCVideoCacher/Services/OpenVRService.cs:line 45
--- End of stack trace from previous location ---
   at VRCVideoCacher.Services.OpenVRService.<>c__DisplayClass1_0.<<Start>b__0>d.MoveNext() in /build/source/VRCVideoCacher/Services/OpenVRService.cs:line 46
   --- End of inner exception stack trace ---
```
