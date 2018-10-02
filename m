From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Emby with dotnet core
Date: Tue, 02 Oct 2018 14:59:05 +0000
Message-ID: <47658.c426306839@nixpkgs.nixlore.dev>
In-Reply-To: <47658@nixpkgs.nixlore.dev>
References: <47658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47658#issuecomment-426306839
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am interested in using dotnet with nixpkgs.
The dotnet-sdk is up to date and can build and run applications but there is also `/pkgs/development/compilers/coreclr`, which is just the runtime.
It might be a good practice to use dotnet-sdk for building but build the wrapper with coreclr. This should result in smaller runtime closures.

There is also `pkgs/build-support/build-dotnet-package` which is actually using mono.
