From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Sun, 02 Jun 2019 08:13:54 +0000
Message-ID: <29661.c498009626@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-498009626
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, I don't know why `makeWrapper` isn't there--I would put it in the regular `buildInputs` rather than `nativeBuildInputs` though.

The code you mention is importing C++ headers. We probably need to add an `-isystem` flag for those too since we only added C headers so far. I don't know off the top of my head what Nix package would provide those. FYI if you want to try to figure it out, you can quickly experiment by doing

```
nix-build [build the cling you currently have] -o ./cling
./cling -isystem /new/path/that/might/have/the/cpp/headers/
# note that this should invoke cling with the new -isystem you add *plus* the one makeWrapper added
```

Also FYI in response to your last question -- `makeWrapper` replaces the existing executable with a short shell script that calls it, so you can just `cat` the wrapped output and you should see the flags.
