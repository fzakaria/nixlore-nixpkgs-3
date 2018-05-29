From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] pythonPackages.bcc-python: init at 0.5
Date: Tue, 29 May 2018 19:04:35 +0000
Message-ID: <41196.c392902473@nixpkgs.nixlore.dev>
In-Reply-To: <41196@nixpkgs.nixlore.dev>
References: <41196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41196#issuecomment-392902473
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the following snippet works fine:
```nix
with import <nixpkgs> {};
python3.pkgs.buildPythonApplication {
  name = "bcc-app";
  format = "other";
  unpackPhase = ":";
  installPhase = ''
    mkdir -p $out/bin/
    cat > $out/bin/script <<EOF
    #!/usr/bin/env python
    import bcc
    print("hello")
    EOF
    chmod +x $out/bin/script
  '';
  propagatedBuildInputs = [ linuxPackages.bcc ];
}
```
```console
$ nix-build
$ result/bin/script
hello
```
So I would say, yes, you can use my version to build your own applications on top of bcc.
