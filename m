From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SleepyHead: use qt5.makeDerivation and fix for Darwin
Date: Sun, 24 May 2020 19:32:20 +0000
Message-ID: <88806.c633283460@nixpkgs.nixlore.dev>
In-Reply-To: <88806@nixpkgs.nixlore.dev>
References: <88806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88806#issuecomment-633283460
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those have nothing to do with sandboxing. As far as I understand, you should be able to switch to `libsForQt5.callPackage` without even a rebuild.

Sandboxing was meant in the context that on Darwin I just use `wrapQtApp` without ever declaring where that comes from. If the build was done in a sandbox it would fail. 

My understanding was that with
`nativeBuildInputs = [ wrapQtAppsHook ];`

this would become a proper build input but of course I might be totally wrong here. BTW, found a similar issue just regarding Emacs (https://github.com/NixOS/nixpkgs/issues/47413). I have the store on MacOS on a dedicated volume called /nix - if that causes the problems. That is some security sandbox, but I don't understand yet how to solve this (using my method the built application works perfectly).
