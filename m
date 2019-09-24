From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad 5 Simulator Fails to run
Date: Tue, 24 Sep 2019 14:11:44 +0000
Message-ID: <63798.c534577254@nixpkgs.nixlore.dev>
In-Reply-To: <63798@nixpkgs.nixlore.dev>
References: <63798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63798#issuecomment-534577254
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a bit of testing. If the wrapper adjusts the LD_LIBRARY_PATH to include libngspice, the SPICE GUI opens, but running a simulation immediately crashes kicad again:
`wrapProgram "$out/bin/kicad" "''${gappsWrapperArgs[@]}" --prefix LD_LIBRARY_PATH : "${libngspice}/lib"`
There is nothing obvious I can find in the strace output, so I'm not sure what exactly is breaking there.
