From: "ozanvos" <ozanvos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Thrust 0.7.6
Date: Sat, 14 Mar 2015 16:40:07 +0000
Message-ID: <5838.c80565866@nixpkgs.nixlore.dev>
In-Reply-To: <5838@nixpkgs.nixlore.dev>
References: <5838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5838#issuecomment-80565866
X-GitHub-Login: ozanvos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not following up on this. Before submitting this I tried compiling Thrust manually and got discouraged about all the bootstrap process and Chromium compilation so I packaged the binaries (which are their intended distribution method) the way node-webkit and atom-shell do it. After @lethalman's comment I wanted to try source builds again but never got around to it.

@vcunat This is a framework like node-webkit but instead of using JS code it uses STDIN for receiving commands and creating the window. My main intention of packaging Thrust was that I have a Haskell wrapper for it (still unpublished, but the API looks like [this](https://gist.github.com/osener/17f16ebd78064d2931b9)) and their binaries don't work on NixOS.

A kinda messy one-liner for creating a window would be:

``` sh
echo '{"_type":"window","_id":1,"_action":"create","_args":{"tag":"WinArgs","root_url":"http://nixos.org/"}}\n--(Foo)++__THRUST_SHELL_BOUNDARY__++(Bar)--\n{"_id":3,"_method":"show","_action":"call","_args":{"tag":"WinArgs"},"_target":1}\n--(Foo)++__THRUST_SHELL_BOUNDARY__++(Bar)--' | thrust_shell
```
