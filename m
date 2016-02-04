From: "scode" <scode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: set-source-date-epoch-to-latest.sh uses non-portable 'stat -c'
Date: Thu, 04 Feb 2016 05:26:27 +0000
Message-ID: <12809.c179645926@nixpkgs.nixlore.dev>
In-Reply-To: <12809@nixpkgs.nixlore.dev>
References: <12809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12809#issuecomment-179645926
X-GitHub-Login: scode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that $path is non-existent, the actual error above is irrelevant to the problem at hand since stat is never executed for an empty set of files; i.e. the included log output is a red herring and mostly just represents how I ended up realizing this was a problem.
