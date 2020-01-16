From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Thu, 16 Jan 2020 12:15:51 +0000
Message-ID: <73262.c575125652@nixpkgs.nixlore.dev>
In-Reply-To: <73262@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#issuecomment-575125652
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, for the delay, I forgot to ping.

I have updated the merge request. You can now get a combined package like this:
```
with dotnetCorePackages; combinePackages { packages = [ sdk_3_1 sdk_2_2 sdk_3_0 sdk aspnetcore_2_1 ]; }
```
The cli tool will be used from the first entry.

I have smuggled in another commit to fix the `apphost` binary, which is used to create executable files for projects with `OutputType=exe`. There is a catch though: If a library specifies a patch version of the environment like `3.0.1`, it might download a nuget package containing a copy of `apphost`, which is not patched.
```
% find ~/.nuget/packages -iname apphost  
/home/bara/.nuget/packages/microsoft.netcore.app.host.linux-x64/3.0.1/runtimes/linux-x64/native/apphost
```
