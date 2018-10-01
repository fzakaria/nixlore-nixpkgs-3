From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail --help doesn't work
Date: Mon, 01 Oct 2018 10:16:11 +0000
Message-ID: <43487.c425857241@nixpkgs.nixlore.dev>
In-Reply-To: <43487@nixpkgs.nixlore.dev>
References: <43487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43487#issuecomment-425857241
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this to `/etc/nixos/configuration.nix` fixes it:

```
security.wrappers = {
  firejail = {
    source = "${pkgs.firejail.out}/bin/firejail";
  };
};
```
