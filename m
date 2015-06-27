From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge pure-darwin stdenv
Date: Sat, 27 Jun 2015 11:11:49 +0000
Message-ID: <8363.c116010266@nixpkgs.nixlore.dev>
In-Reply-To: <8363@nixpkgs.nixlore.dev>
References: <8363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8363#issuecomment-116010266
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt everything using the pure stdenv in a sandbox, and `perl520` builds fine. Here's the output of `type -P pwd`:

```
/nix/store/gsxgh07wdb92vxfa9p6m3l5j43v4mznj-bootstrap-tools/bin/pwd
```

I suppose I can nuke `/nix` again and see what happens when I build everything outside of a sandbox...

(I am a little surprised that the `pwd` in the pure stdenv is coming from the bootstrap-tools, but perhaps that's intended?)
