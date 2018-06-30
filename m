From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS 10.14 Mojave
Date: Sat, 30 Jun 2018 10:19:57 +0000
Message-ID: <42719.c401531980@nixpkgs.nixlore.dev>
In-Reply-To: <42719@nixpkgs.nixlore.dev>
References: <42719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42719#issuecomment-401531980
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change shouldn't impact compatibility, this only changes the Libsystem shim we use to hide new symbols that might not be available on older versions (Libsystem is impure). Removing symbols or system libraries in that list generally works fine everywhere and if there is a problem it's usually only in a few packages.
