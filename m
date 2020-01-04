From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Sat, 04 Jan 2020 00:43:37 +0000
Message-ID: <64703.c570740125@nixpkgs.nixlore.dev>
In-Reply-To: <64703@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#issuecomment-570740125
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who wants to use chronograf in the mean time, a docker version is simple to write. I also found https://github.com/m1cr0man/nix-configs/tree/9520cc569f690d0f3603be91c637cef23d00ffff/packages/chronograf but that does not seem to build, unfortunately.

````
  docker-containers."chronograf" = {
    after = [ "influxdb.service" ];
    args = [
      "--network host"
      "-v /var/lib/chronograf:/var/lib/chronograf"
      "--user ${chronografUid}:${chronografGid}"
      "chronograf"
    ];
  }
