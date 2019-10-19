From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_3: init at 3.0.100
Date: Sat, 19 Oct 2019 11:27:33 +0000
Message-ID: <69392.c544132042@nixpkgs.nixlore.dev>
In-Reply-To: <69392@nixpkgs.nixlore.dev>
References: <69392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69392#issuecomment-544132042
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now have a fully working dotnet-sdk for .NET Core 3.0.100 available at https://github.com/juselius/nixpkgs/blob/dotnet-sdk-3/pkgs/development/compilers/dotnet/sdk/3.nix. 

It's a bit of an ugly hack, but it works. The main problem is that dotnet wants copy, and locally modify the "apphost" binary into the obj directory. If apphost is copied with read-only permissions from the store, the build fails since the binary cannot be modified. The solution is to wrap the dotnet binary with a script which points DOTNET_ROOT to a local sdk in $HOME/.dotnet/sdk/${version}, which contains a rw copy of apphost. Everything else is just symlinked to the ro sdk in the store.
 
I should point out that I have only tested with netcoreapp3.0 and netstandard2.0.
