From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: improve cross platform support & fix licensing issues, resolves #7013
Date: Sat, 28 Mar 2015 21:56:36 +0000
Message-ID: <7047.c87317817@nixpkgs.nixlore.dev>
In-Reply-To: <7047@nixpkgs.nixlore.dev>
References: <7047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7047#issuecomment-87317817
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the build with a function `disDarwinFix` for the temporary hacks to disable broken dependencies and for permanent fixes I wrapped the configure flags arguments in an if statement so that is isn't to complicated to modify (`disDarwinFix` does the same thing, but is cleaner so that it is easier to remove once things are fixed).  Hopefully this should resolve the issue if it failing to evaluate because of the unsupported dependencies in the arguments.
