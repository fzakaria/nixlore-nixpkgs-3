From: "vizanto" <vizanto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram & friends depend on linux kernel shebang feature
Date: Wed, 18 Nov 2015 21:28:39 +0000
Message-ID: <11133.c157870148@nixpkgs.nixlore.dev>
In-Reply-To: <11133@nixpkgs.nixlore.dev>
References: <11133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11133#issuecomment-157870148
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related is `patchShebang`, because it removes `/usr/bin/env` which is a binary that makes the original scripts work.

In other words, originally `gem` starts with 

```
#!/usr/bin/env jruby
```

After `patchShebang`

```
#!/nix/store/5cxwjdd1izi7gk0i3csl1ifb2y6m69p1-jruby-9.0.4.0/bin/jruby
```
