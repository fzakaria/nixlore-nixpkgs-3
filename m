From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/95] canceled
Date: Tue, 28 Jun 2016 19:15:46 +0000
Message-ID: <16567.c229152782@nixpkgs.nixlore.dev>
In-Reply-To: <16567@nixpkgs.nixlore.dev>
References: <16567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16567#issuecomment-229152782
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm

> Hm, so does this mean that upstream does not, for some reason, make use of pkg-config to set the appropriate linker flags? Seems like an oversight on their part.

Not sure. There's a Makefile that's being auto-generated from the Makefile.fpc as used with the Lazarus IDE's lazbuild system and FPCMake. But I haven't had luck using it myself so I suspect the redditor knew what they were doing when they chose to use Lazarus directly instead. Maybe someone more familiar with freePascal would be able to work this out.

> You can try builtins.parseDrvName to see how the name attribute is interpreted. I'd say portaudio is misnamed...

I've played around with _(builtins.parseDrvName name).version;_, _(builtins.parseDrvName name).name;_ and printing out the values in _postInstall_ with _echo_ and ended up using a variation of https://nixos.org/nixpkgs/manual/#sec-package-naming recommended. 

Note there seems to be a github repository over at https://github.com/leonsoft-kras/transmisson-remote-gui/ that's making fresh point releases. I'm not sure if it's a fork, pseudonymous or collaborative work, but since Yury Sidorov original sourceforge.net SVN repository hasn't made references to the github repository and is still being updated, I'm inclined to follow the redditor's decision to stick with the SVN last point 5.0.1 SVN release and suffix with the svn rXXX releases.

> IMO, that's way too conservative: with sufficient knowledge of the software...

I'm not familiar with freePascal or Darwin so I'm inclined to stick to the policy here seeing as how strongly it's worded.

Thanks
