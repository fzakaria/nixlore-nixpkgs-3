From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package Request] Gradle (auto) completion
Date: Fri, 03 Aug 2018 15:37:54 +0000
Message-ID: <42799.c410292116@nixpkgs.nixlore.dev>
In-Reply-To: <42799@nixpkgs.nixlore.dev>
References: <42799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42799#issuecomment-410292116
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly confused, are you sure that it's not caused by something else?
I tested it with a VM from `nixpkgs` master and inside `gradle` and `./gradlew` work perfectly fine:

```nix
{
  gradle = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ gradle gradle-completion ];
  };
}
```

What I suspect now is that it could be caused by your user profile. I'm not sure if `bash-completion` actually pulls completion scripts from `~/.nix-profile`. Would you mind checking this with a VM or by adding `gradle-completion` to `environment.systemPackages` in your `configuration.nix`?
