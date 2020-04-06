From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Mon, 06 Apr 2020 14:55:08 +0000
Message-ID: <61923.c609845030@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-609845030
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvgoran I don't mean to come off as troublesome, but I really can't stress enough how you have been mislead by this module to think it was reproducible. As soon as you set `createDatabase` to `true` all reproducibility went out the window. Please do not rely on options like `createDatabase` for anything more than mere convenience.

For example, take this config:
```
database = {
  passwordFile = pkgs.writeText "password" "first-password";
  createDatabase = true;
};
```
And replace it with this configuration:
```
database = {
  passwordFile = pkgs.writeText "password" "second-password";
  createDatabase = true;
};
```
You have lost all reproducibility. I **really** **really** **really** want to stress these types of options lead to systems which are **not** reproducible. Documenting this and trying to bring a better understanding of the issue to the attention of our users and developers has been something @grahamc, @flokli and myself have been discussing over the past few months.

See https://github.com/NixOS/nixpkgs/blob/f53bdf3dda32ebdfc4609e81a3aaa919d9d2514e/nixos/modules/services/misc/gitea.nix#L336 for specifics if required.
