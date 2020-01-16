From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacer: init at 1.1.0
Date: Thu, 16 Jan 2020 19:01:19 +0000
Message-ID: <77808.c575296079@nixpkgs.nixlore.dev>
In-Reply-To: <77808@nixpkgs.nixlore.dev>
References: <77808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77808#issuecomment-575296079
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program is not completely hermetic because it tries to launch executables out of band with  https://github.com/oguzhaninan/Stacer/search?p=1&q=CommandUtil%3A%3Aexec&unscoped_q=CommandUtil%3A%3Aexec

I'm not sure if it's ok for the administration tool to have hardcoded paths to executables where appropriate, because some could be optional features or ones, as @dtzWill, don't make sense in NixOS. Example of what I recommend https://github.com/NixOS/nixpkgs/issues/65252#issuecomment-538781768. It's also cool to inject into `PATH` via the wrapper, but that's less reliable.
