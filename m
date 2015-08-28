From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Go 1.5 has a runtime dependency on go 1.4.2
Date: Fri, 28 Aug 2015 10:25:49 +0000
Message-ID: <9488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9488
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the go 1.5 closure about 171 MB larger than it needs to be.

```
$ nix-store -qR /nix/store/y4w3w7w7hhn087z8apd27swga11sigba-go-1.5
...
/nix/store/qkyzd4mh70rrg8zhsdwcmzrynij6m7qa-go-1.4.2
/nix/store/y4w3w7w7hhn087z8apd27swga11sigba-go-1.5
```

This appears to be caused by some references to source files in the go 1.5 executables:

```
$ strings /nix/store/y4w3w7w7hhn087z8apd27swga11sigba-go-1.5/share/go/pkg/bootstrap/bin/compile | grep qkyzd4mh7
/nix/store/qkyzd4mh70rrg8zhsdwcmzrynij6m7qa-go-1.4.2/share/go
/nix/store/qkyzd4mh70rrg8zhsdwcmzrynij6m7qa-go-1.4.2/share/go/src/text/tabwriter/tabwriter.go
/nix/store/qkyzd4mh70rrg8zhsdwcmzrynij6m7qa-go-1.4.2/share/go/src/hash/hash.go
...
```

@lethalman, @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9488
