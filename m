From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitscope: refactored to expose to nixpkgs-lint
Date: Sun, 14 Jan 2018 23:17:49 +0000
Message-ID: <33834.c357551292@nixpkgs.nixlore.dev>
In-Reply-To: <33834@nixpkgs.nixlore.dev>
References: <33834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33834#issuecomment-357551292
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh shoot. In the `buildFHSUserEnv` call I set the name attribute to `toolName` which probably explains the pathname. After the derivation is produced, I override the name to include the version. I did this to ensure the produced bin for the FHS user env was equal to toolName. I couldn't find anything on producing a FHS  env through `buildFHSUserEnv` where I could specify the name and the destination as is possible with `writeTextFile`.

I though about using a `writeTextFile` call to set the name and destination of the binary to whatever I want and then, inside that script, fire up the FHS env, but felt that was jumping through too many hoops for something that should be simple.

How would you have tackled this?
