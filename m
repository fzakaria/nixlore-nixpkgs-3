From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A derivation to merge multiple outputs
Date: Mon, 12 Mar 2018 22:07:22 +0000
Message-ID: <36883.c372478938@nixpkgs.nixlore.dev>
In-Reply-To: <36883@nixpkgs.nixlore.dev>
References: <36883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36883#issuecomment-372478938
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think buildEnv can do this now. Just something like:

```
buildEnv {
  name = "test";
  paths = [foo];
  extraOutputsToInstall = [ "dev" "out" ];
}
```
