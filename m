From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Sat, 05 Jan 2019 06:59:36 +0000
Message-ID: <53300.c451633478@nixpkgs.nixlore.dev>
In-Reply-To: <53300@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#issuecomment-451633478
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One worthy addition to this PR is the [Sole Survivor](https://github.com/MustaphaTR/sole-survivor) mod:

```bash
  ss = buildOpenRAMod {
    version = "72";
    title = "Sole Survivor";
    description = "A re-imagination of the original Command & Conquer: Sole Survivor game";
    homepage = https://github.com/MustaphaTR/sole-survivor;
    src = fetchFromGitHub {
      owner = "MustaphaTR";
      repo = "sole-survivor";
      rev = "fad65579c8b487cef9a8145e872390ed77c16c69";
      sha256 = "0h7is7x2qyvq7vqp0jgw5zrdkw8g7ndd82d843ldhnb0a3vyrk34";
    };
    engine = rec {
      version = "becfc15";
      src = fetchFromGitHub {
        owner = "OpenRA";
        repo = "OpenRA" ;
        rev = version;
        sha256 = "0id8vf3cjr7h5pz4sw8pdaz3sc45lxr21k1fk4309kixsrpa7i0y";
        name = "engine";
        inherit extraPostFetch;
      };
    };
  };
```
