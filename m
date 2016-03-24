From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deco: init at 0.0.1
Date: Thu, 24 Mar 2016 22:14:35 +0000
Message-ID: <14180.c201047069@nixpkgs.nixlore.dev>
In-Reply-To: <14180@nixpkgs.nixlore.dev>
References: <14180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14180#issuecomment-201047069
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch phase occurs before the build and typically alters the program source; the fixup phase occurs after the install (into `$out`) and typically alters the build outputs. What you have is something in between, at that point the deco script has already been copied to `$out`, so patching the source won't do anything. You need to change it to `substituteInPlace $out/bin/deco ...`.
