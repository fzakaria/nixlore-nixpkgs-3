From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Limited documentation on the dotnet/mono framework
Date: Mon, 28 Feb 2022 17:45:38 +0000
Message-ID: <28294.c1054507072@nixpkgs.nixlore.dev>
In-Reply-To: <28294@nixpkgs.nixlore.dev>
References: <28294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28294#issuecomment-1054507072
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am fairly limited in my knowledge of the inner workings and best-practice of .NET landscape, but would it be possible to use makeWrapper and use ${pkgs.dotnet}/bin ${self}/lib/..../tool.dll where self is the fetchNuget already builds all dll. I assume this would make it platform and OS independent. What would be the caveats around this method?

That would use the cross platform executable, instead of a native one. Not a huge issue, but it means startup times will be a bit slower. It's also not building from source, but instead using a fetched DLL. Should work fine as a temporary workaround though :+1:
