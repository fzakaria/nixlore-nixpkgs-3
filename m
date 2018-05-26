From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vagrant salt provisioner is broken
Date: Sat, 26 May 2018 13:29:12 +0000
Message-ID: <6374.c392261591@nixpkgs.nixlore.dev>
In-Reply-To: <6374@nixpkgs.nixlore.dev>
References: <6374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6374#issuecomment-392261591
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
pkgs.vagrant.overrideDerivation (o: {
  preFixup = ''
    chmod -x $out/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/plugins/provisioners/salt/bootstrap-salt.sh
  '';
  postFixup = ''
    chmod +x $out/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/plugins/provisioners/salt/bootstrap-salt.sh
  '';
})

```
