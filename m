From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package Request] Gradle (auto) completion
Date: Wed, 25 Jul 2018 18:55:08 +0000
Message-ID: <42799.c407859191@nixpkgs.nixlore.dev>
In-Reply-To: <42799@nixpkgs.nixlore.dev>
References: <42799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42799#issuecomment-407859191
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rechecked with the following vm config (which is basically the same as the settings I posted in my commit message):

```nix
{
  gradlefoo = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.gradle pkgs.gradle-completion ];
    programs.zsh.enable = true;
  };
}
```

It seems to work perfectly fine with `gradle *cmd*`, however the validation breaks with `./gradlew` (didn't test this, mostly use `gradle` as it's easier to type :sweat_smile:)

It shouldn't be too hard to fix this, I'll ping you when it's done.
