From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: Ryujinx
Date: Fri, 31 Jul 2020 11:54:45 +0000
Message-ID: <85684.c667082977@nixpkgs.nixlore.dev>
In-Reply-To: <85684@nixpkgs.nixlore.dev>
References: <85684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85684#issuecomment-667082977
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've packaged Ryujinx with #94329.
Was able to fix the 
`00:00:01.686 | Application Glib_UnhandledException: Unhandled exception caught: System.InvalidCastException: Unable to cast object of type 'OpenTK.Platform.X11.X11WindowInfo' to type 'OpenTK.Platform.Linux.LinuxWindowInfo'.` 
problem by providing `libX11`. This also builds it from source, rather than using something like `steam-run`.
