From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: use -a "$0" in almost last exec
Date: Tue, 24 Mar 2020 17:21:12 +0000
Message-ID: <83296.c603385020@nixpkgs.nixlore.dev>
In-Reply-To: <83296@nixpkgs.nixlore.dev>
References: <83296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83296#issuecomment-603385020
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went back and forth on this design when working on the quartus package, and I'm not sure I like using `$0`. If a user linked to `$out/bin/$executable` (where `$executable` is not the wrapper script, but one of the links) using a different name, this would mangle `$0`, in a way that it wouldn't if the output was an actual real script that set the command (which is the design I went for in the end).

I would suggest a slightly more invasive change, something along the line of

```
runScript = {
  'path/inside/out' = myScript;
};
```
Then, if `runScript` is a string, `buildFHSUserEnv` can go on as it does now. If it is an attrset, it can link and wrap each of the individual values. This seems more robust to me, but I'd appreciate comments.
