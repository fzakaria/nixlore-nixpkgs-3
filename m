From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mono is outdated
Date: Sat, 02 Jun 2018 15:11:07 +0000
Message-ID: <39216.c394094140@nixpkgs.nixlore.dev>
In-Reply-To: <39216@nixpkgs.nixlore.dev>
References: <39216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39216#issuecomment-394094140
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an attempt to update mono to the current stable version. Everything seems to work fine so far, except for latest msbuild. I am wondering if anybody else is interested in updating this and may help.

It seems that there is at least one file coming from msbuild (Microsoft.Common.props) which is expected to be placed under mono in /nix/store. Yet, if I am to create a msbuild package, the msbuild package must depend on the mono package, and not the way around. So I am at a loss how to resolve this.

In more detail.

Previously, mono shipped its own implementation of msbuild, called xbuild. There is still xbuild 14.0 in current mono sources, which builds and runs just fine. However, starting with 15.0, xbuild is deprecated and mono maintains their own branch of msbuild at https://github.com/mono/msbuild/. If I change version and hash in current mono package, and then attempt to use binary packages of msbuild from https://github.com/mono/msbuild/releases, msbuild fails for me with error

>>> "Unable to create directory "/Debug/". Access to the path "/Debug/" is denied."

And (sometimes, only in some projects), the closer-to-root-cause

>>> The imported project "/nix/store/ifpwn28g6rw8ki2a7ngyiwq9i8zqy95l-mono-5.12.0.226/lib/mono/xbuild/15.0/Microsoft.Common.props" was not found. Confirm that the path in the <Import> declaration is correct, and that the file exists on disk.  /home/jdanek/Downloads/msbuild/msbuild/Sdks/Microsoft.NET.Sdk/Sdk/Sdk.props

A temporary solution for this is to set

    export MSBuildExtensionsPath=/home/jdanek/Downloads/msbuild/msbuild/Extensions

and then msbuild runs correctly.

My conclusion is that I need to take content of msbuild/msbuild/Extensions/15.0 and put it under /nix/store/ifpwn28g6rw8ki2a7ngyiwq9i8zqy95l-mono-5.12.0.226/lib/mono/xbuild/15.0/. How can I do that, since I need to have mono already in place, so I can build msbuild?
