From: "joscha" <joscha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: npm link fails due to read-only fs
Date: Mon, 10 Jun 2024 13:25:55 +0000
Message-ID: <16441.c2158378976@nixpkgs.nixlore.dev>
In-Reply-To: <16441@nixpkgs.nixlore.dev>
References: <16441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16441#issuecomment-2158378976
X-GitHub-Login: joscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using `home-manager`, you can add this to your `home.activation` section:

```nix
  home.file.".npmrc".text = lib.generators.toINIWithGlobalSection {} {
    globalSection = {
      prefix = "${homeDirectory}/.npm-packages";
    };
  };
```
