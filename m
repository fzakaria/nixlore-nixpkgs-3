From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: future painpoints in building nix packages from source
Date: Sat, 16 May 2020 10:24:02 +0000
Message-ID: <46764.c629623664@nixpkgs.nixlore.dev>
In-Reply-To: <46764@nixpkgs.nixlore.dev>
References: <46764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46764#issuecomment-629623664
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through the list of URLs generated via

```
egrep -rn "url = \"https://.*github.*pull.*.patch"
```

and the only problematic URL is this one:

`https://github.com/WebAssembly/wabt/pull/1408/commits/9115d0c55067435ec9c55924e8a2bb151bac095d.patch` - this happened because of the push force in the PR branch.

Highlighting @eadwu so he knows about the issue. A better way is to use this URL https://github.com/WebAssembly/wabt/pull/1408.patch which picks up all the commits in the PR branch regardless of their commithash and thus survives force pushes in the PR branch.
