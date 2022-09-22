From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: Consider using Apple's source release on darwin
Date: Thu, 22 Sep 2022 02:56:48 +0000
Message-ID: <62353.c1254454916@nixpkgs.nixlore.dev>
In-Reply-To: <62353@nixpkgs.nixlore.dev>
References: <62353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62353#issuecomment-1254454916
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm willing to work on the technical problem of maintaining a patch to add this support to nixpkg's OpenSSH. Given the attitude of Homebrew and Macports, what's our temperature for adding this to all Darwin OpenSSH packages?

---
I ran into this when trying to switch to `git` with send-email support. In case this helps someone, the [home-manager docs](https://nix-community.github.io/home-manager/options.html#opt-programs.git.package) (at this time) say to use `pkgs.gitFull`, but I didn't realize that this changes `git` to use nixpkg's `openssh`. I was able to work around this by building a custom version of `git`:

```
pkgs.git.override {
  sendEmailSupport = true;
  withSsh = !pkgs.stdenv.isDarwin;
}
```
