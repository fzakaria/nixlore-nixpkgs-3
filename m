From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 06 Jan 2020 15:05:07 +0000
Message-ID: <76653.c571172244@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-571172244
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I think `src/` should be discovered from the `.agda-lib` file. This is how Agda understands what is referred to in `Everything.agda`, as far as I know.

This does work, just not when I'm using the hacks above to try to compile stuff separately (as this is just taking the import statement in the `Everything.agda` file and turning it into a filename by replacing the dots by slashes). This could maybe be solved by creating temporary files that just import one of the modules, running agda on that, then deleting the file.
