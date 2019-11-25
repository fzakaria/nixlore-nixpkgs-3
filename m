From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm8: 19.1.1 -> 19.2.1
Date: Mon, 25 Nov 2019 23:00:28 +0000
Message-ID: <72331.c558379346@nixpkgs.nixlore.dev>
In-Reply-To: <72331@nixpkgs.nixlore.dev>
References: <72331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72331#issuecomment-558379346
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hlolli:

> strange thing just happened, linux timed out, not surprising. But so did Darwin too, but I guess Darwin wasn't behaving well to the stop sign ( so it's still running, and realistically, it will run for another 4-6 Hours).

Yeah, there is a timeout of 3600 secs configured in ofBorg. I'm not sure if there is a way to override it for a build. 
How long does the graalvm build itself take? Here it looks like it starts building llvm and what not, which of course cuts into the time. 

If the build itself is not too crazy heavy, it might help to just wait for the dependencies to appear in the binary caches. Otoh, if it times out on amd64, it's unlikely going to be faster.

> ADDED: Darwin timed out as well. So I guess ofborg isn't of much use here.

Maybe there is some way to invoke that differently or some other resources one could use to test.
Let's see. Maybe @grahamc or @NixOS/darwin-maintainers can help out here.
