From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS: ranlib timestamp resolution bugs break parallel builds?
Date: Fri, 30 Nov 2018 04:16:03 +0000
Message-ID: <51221.c443085487@nixpkgs.nixlore.dev>
In-Reply-To: <51221@nixpkgs.nixlore.dev>
References: <51221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51221#issuecomment-443085487
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually thinking more about it we can probably just build cctools-port to target 10.13 (through $MACOSX_DEPLOYMENT_TARGET) -- since the one feature requiring 10.13 (utimensat) in that package is runtime-optional through weak linking, I think the builds will still work on older versions on MacOS. Will need to give it a shot.
