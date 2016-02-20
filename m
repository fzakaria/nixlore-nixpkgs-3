From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl list-unit-files" doesn't work
Date: Sat, 20 Feb 2016 21:15:03 +0000
Message-ID: <1083.c186682908@nixpkgs.nixlore.dev>
In-Reply-To: <1083@nixpkgs.nixlore.dev>
References: <1083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1083#issuecomment-186682908
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now running systemd (v228, current on unstable) with this tiny change https://github.com/mjhoy/systemd/commit/5e45c1da38ba5f9698ab1302332b8a7cf64e3b99. It seems to fix both `list-unit-files` and `is-enabled`. When I tested it from within a container it did not work, but that could be because the container uses the old systemd (is this possible?)

That said I hardly do anything fancy with systemd, nor do I understand the system very well. If you would like to try the patch yourself you can plug this into `configuration.nix`:

```
systemd.package = (pkgs.lib.overrideDerivation pkgs.systemd (attrs: {
  src = pkgs.fetchFromGitHub {
    owner = "mjhoy";
    repo  = "systemd";
    rev   = "5e45c1da38ba5f9698ab1302332b8a7cf64e3b99";
    sha256 = "0f02dd4jzynycf4ixbqn4rhwxvy592msqavvhafkd5a3dw0wh9vb";
  };
}));
```

I can submit a PR to nixos/systemd if people think this makes sense. I fully expect that I'm missing something big, though, and this is a bad patch.
