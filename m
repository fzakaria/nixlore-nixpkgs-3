From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle: `nix-build` failed but `nix-shell --run ` buildPhase commands success.
Date: Tue, 15 May 2018 20:11:41 +0000
Message-ID: <40423.c389297639@nixpkgs.nixlore.dev>
In-Reply-To: <40423@nixpkgs.nixlore.dev>
References: <40423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40423#issuecomment-389297639
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try doing this:

```export GRADLE_USER_HOME=$PWD```

$HOME is not set in Nix builders. You can do this behavior in nix-shell using the ```--pure``` command.
