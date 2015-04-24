From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Errors in hooks (such as postUnpack) get ignored
Date: Fri, 24 Apr 2015 14:26:41 +0000
Message-ID: <7524.c95948403@nixpkgs.nixlore.dev>
In-Reply-To: <7524@nixpkgs.nixlore.dev>
References: <7524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7524#issuecomment-95948403
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`runOneHook` seems to be a different story.  It looks like this function is supposed to try out different hooks until it finds one that succeeds.  So it would make more sense to leave the call for the hook inside of the if statement but pass a `-e` option to the subshell the executes the hook.

```
# Run all hooks with the specified name, until one succeeds (returns a                                                                                 
# zero exit code). If none succeed, return a non-zero exit code.                                                                                       
runOneHook() {
  ...
}
```
