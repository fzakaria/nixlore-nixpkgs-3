From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlusterFS python tools all have import errors
Date: Mon, 08 May 2017 20:48:05 +0000
Message-ID: <25620.c299986315@nixpkgs.nixlore.dev>
In-Reply-To: <25620@nixpkgs.nixlore.dev>
References: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620#issuecomment-299986315
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up on IRC:

```
nh2: FRidh: should that be `set` or `--set` to makeWrapper?
FRidh: nh2: --set
nh2: FRidh: for some reason, that makes me end up with just `export PYTHONPATH=":"`; `--prefix` doesn't have this problem
nh2: FRidh: I'm using
nh2: wrapProgram $out/bin/gluster-eventsapi --set PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${python2Packages.requests}):$(toPythonPath ${python2Packages.prettytable}):$PYTHONPATH"
nh2: am I invoking it incorrectly?
nh2: maybe that ` : `?
FRidh: nh2: the colon should indeed be removed in the case of --set
nh2: I guess that's what `separator="${params[$((n + 2))]}";` does for --prefix
nh2: sometimes I have to shiver in presence of the amount of shell scripting in nixpkgs
FRidh: then you're not the only one
nh2: FRidh: I can run `gluster-eventsapi` now without import error. But there's still the problem that it says ".gluster-eventsapi-wrapped: error: too few arguments" instead of "gluster-eventsapi: error: too few arguments" -- the "wrapped" makes it into argv[0]. I think this is related to the `exec -a` you mentioned, and which I can see in the wrapper script. But I didn't understand from your reply: Is there a fix for that?
FRidh: nh2: Unfortunately not. wrapPythonPrograms patches the script to set `sys.argv[0]` so that does solve some issues
```
