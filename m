From: "raphaklaus" <raphaklaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use the docker daemon
Date: Fri, 27 Sep 2024 16:15:49 +0000
Message-ID: <47201.c2379635080@nixpkgs.nixlore.dev>
In-Reply-To: <47201@nixpkgs.nixlore.dev>
References: <47201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47201#issuecomment-2379635080
X-GitHub-Login: raphaklaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up installing Colima as the Docker engine and it worked flawlessly. My config looks like:
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    # Docker
    colima
    docker
    docker-compose
  ];
}
```
And then I start the Colime service like: `colima start` and then use `docker` normally. :)
