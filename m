From: "georgewsinger" <georgewsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: 12.0.0 -> 12.1.0
Date: Thu, 02 Apr 2020 18:16:42 +0000
Message-ID: <83677.c608022948@nixpkgs.nixlore.dev>
In-Reply-To: <83677@nixpkgs.nixlore.dev>
References: <83677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83677#issuecomment-608022948
X-GitHub-Login: georgewsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `$out/libexec/Mathematica/SystemFiles/Links/SecureShellLink/LibraryResources/Linux-x86-64/libSecureShellLink.so` isn't able to find `libcrypto` or `libssl` libraries, which breaks `RemoteConnect` (among other things): https://mathematica.stackexchange.com/questions/218633/remoteconnect-yields-missing-library-error
