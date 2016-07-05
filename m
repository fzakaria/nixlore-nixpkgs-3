From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: single binary build
Date: Tue, 05 Jul 2016 06:34:16 +0000
Message-ID: <16406.c230397711@nixpkgs.nixlore.dev>
In-Reply-To: <16406@nixpkgs.nixlore.dev>
References: <16406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16406#issuecomment-230397711
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens it looks like the env binary broke after this change, this script will fail with `./foo: line 2: print: command not found`. It looks like `sh` or `bash` is used and the arguments are just ignored.

```
#!/nix/store/4g28y97ma9zm431y61b0czf4lrphgh1w-coreutils-8.25/bin/env python
print 'foo'
```
