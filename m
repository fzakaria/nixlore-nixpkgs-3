From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Child Bash shells misbehave
Date: Sun, 23 Jul 2017 19:29:08 +0000
Message-ID: <27126.c317276094@nixpkgs.nixlore.dev>
In-Reply-To: <27126@nixpkgs.nixlore.dev>
References: <27126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27126#issuecomment-317276094
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavidEGrayson 

I wouldn't be opposed to changing the names (maybe `bash` and `bashMinimal`), but I assume for simplified bootstrapping we still want to use the minimal bash at build time? Maybe it's not worth it, but I wouldn't mind if the condition isn't too hard.

----

I think a good interface would be
```nix
builtins.derivation {
  PATH = builtins.map (p: p + "/bin/") [ foo bar baz ];
  # Nix will append rather than overwrite, using the specified
  # deliminator, in an impure nix-shell 
  __listDelims = {
    PATH = ":";
    # Space is default, like today.
  };
  ...
}
```

Until the propagation logic is rewritten, nixpkgs can just do `PATH = [ (if ERRRR_SOMETHING then bash else bashMinimal) ]`. Not quite sure how that condition should work though :).

---

Also, don't get me wrong. `stdenv/setup` is way too complex and should be Nix anyways.
