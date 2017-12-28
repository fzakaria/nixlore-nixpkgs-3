From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chkrootkit: some tests result show INFECTED.
Date: Thu, 28 Dec 2017 23:27:49 +0000
Message-ID: <33091.c354373941@nixpkgs.nixlore.dev>
In-Reply-To: <33091@nixpkgs.nixlore.dev>
References: <33091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33091#issuecomment-354373941
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using #33152 and this nix expression:

(modify local path to an appropriate location)

```
with import /home/will/nixpkgs {};
mkShell {
  nativeBuildInputs = [
    (coreutils.override { singleBinary = false; })
    binutils
    chkrootkit
  ];
}
```

Results in much better output.  Also, consider using the -q flag to be less noisy:

```
$ cd /path/containing/above/default-dot-nix
$ sudo nix-shell
$ chkrootkit -q
```
