From: "drets" <drets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS services.gitlab-runner builds fail
Date: Wed, 13 Nov 2019 14:35:40 +0000
Message-ID: <53985.c553430537@nixpkgs.nixlore.dev>
In-Reply-To: <53985@nixpkgs.nixlore.dev>
References: <53985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53985#issuecomment-553430537
X-GitHub-Login: drets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I faced the same error message and hotfixed it by adding `pkgs.su`.

So, I could run my nodejs tests using:
```
    gitlab-runner = {
      enable = true;
      configFile = /etc/gitlab-runner/config.toml;
      packages = [ pkgs.bash pkgs.su pkgs.nodejs-12_x ];
    };
```
I hope it may save time for someone.
