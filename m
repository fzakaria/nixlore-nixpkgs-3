From: "trevorcook" <trevorcook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd installation of docker is incomplete.
Date: Mon, 07 Oct 2019 12:08:25 +0000
Message-ID: <70407.c538978451@nixpkgs.nixlore.dev>
In-Reply-To: <70407@nixpkgs.nixlore.dev>
References: <70407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70407#issuecomment-538978451
X-GitHub-Login: trevorcook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following fixed my problem. These lines are  inserted after line 149 in [docker/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/docker/default.nix#L149)

    substituteInPlace $out/etc/systemd/system/docker.service \
          --replace "ExecStart=/usr/bin/dockerd" "ExecStart=$out/bin/dockerd"
    install -Dm644 ./components/engine/contrib/init/systemd/docker.socket $out/etc/systemd/system/docker.socket

Is this something people usually submit a pull request for?
