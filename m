From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake complains with "sh: ps: command not found" in Nix on darwin
Date: Sun, 12 Oct 2014 15:20:43 +0000
Message-ID: <2561.c58804430@nixpkgs.nixlore.dev>
In-Reply-To: <2561@nixpkgs.nixlore.dev>
References: <2561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2561#issuecomment-58804430
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant code in cmake is https://github.com/Kitware/CMake/blob/a22570ea19904b08afae204f378c6f5febd7f534/Source/kwsys/SystemInformation.cxx#L3574 I believe. The `adv_cmds` package on opensource.apple.com contains the Apple ps. I'll likely get it building as part of my revamp of the darwin stdenv, and if I'm feeling particularly charitable I might even hook it into cmake. In the mean time, I'd probably just leave this alone, since I don't think we're far off from having a sensible darwin stdenv.
