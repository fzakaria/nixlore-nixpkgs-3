From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Wed, 19 Dec 2018 23:40:17 +0000
Message-ID: <44047.c448791673@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-448791673
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bhipple! (Sorry if it sounds condescending.) Were those the exact commands you have used while on this feature branch?

`nix-shell` has the annoying behaviour where it will not default to `.` as input like one would expect using `nix-build`.

While having the feature branch checked out, and assuming you're in the directory, try using:

```
nix-shell -I nixpkgs=$PWD --pure -p heaptrack --run "heaptrack_gui"
```

When using your commands, I do get the same error as you do, and it works on my end when using the appropriate command. Note that it may take a while to build Qt and dependencies.
