From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Credstash not runnable as an application
Date: Mon, 10 Dec 2018 00:48:12 +0000
Message-ID: <47751.c445600990@nixpkgs.nixlore.dev>
In-Reply-To: <47751@nixpkgs.nixlore.dev>
References: <47751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47751#issuecomment-445600990
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I think I figured out what was going on. I put up PR #51807 describing the issue and the fix in more detail. Maybe there's a cleaner solution, but I guess that's what the PR process is for :grin: 

In the meantime, here's the solution rolled into an overlay:
```nix
self: super: {
  credstash = with super.python3Packages; toPythonApplication (
    credstash.overridePythonAttrs (old: rec {
      postInstall = "rm $out/bin/credstash.py";
    })
  );
}
```
