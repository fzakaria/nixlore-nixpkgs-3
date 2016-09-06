From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support declarative container options in imperative setup
Date: Tue, 06 Sep 2016 13:17:43 +0000
Message-ID: <18355.c244946711@nixpkgs.nixlore.dev>
In-Reply-To: <18355@nixpkgs.nixlore.dev>
References: <18355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18355#issuecomment-244946711
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imperative bind mounts should be possible via `machinectl bind <machine> <hostpath> [<containerpath>]` optionally with `--mkdir` to create the path inside the container.

I doubt they persist across reboots but have not tested.

If you are looking for a declarative way, this works:
```
containers.<machine>.bindMounts."<containerpath>".hostPath = "<hostpath>";
```
