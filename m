From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: Incorrect detection of system-wide TCL
Date: Tue, 01 Mar 2016 09:35:12 +0000
Message-ID: <12814.c190634010@nixpkgs.nixlore.dev>
In-Reply-To: <12814@nixpkgs.nixlore.dev>
References: <12814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12814#issuecomment-190634010
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That the build config picks up your system tcl suggests to me that the build is unsandboxed. Problems with impure builds are to be expected and not worth working around (IMO).

Could you re-run the build without explicitly disabling tcl support using `nix-build --option build-use-sandbox true` or otherwise ensuring that the build is sandboxed?
