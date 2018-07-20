From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Fri, 20 Jul 2018 08:57:32 +0000
Message-ID: <18315.c406535764@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-406535764
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.0 is out for some time now. How is your experience with using `nix run`?

### `default.nix` in project folder
```nix
with import <nixpkgs> {};
buildEnv {
  name = "myEnv";
  paths = [ python2 python3 ];
}
```
and execute `nix run`.

### overlay
```nix
self: super: {

  hello = super.hello.overrideAttrs(oldAttrs: { name = "foo"; });

  envs = let
    items = {

      env1 = super.buildEnv {
        name = "env1";
        paths = with super; [ python2 python3 ];
      };

      env2 = super.buildEnv {
        name = "env2";
        paths = with self; [ hello ];
      };
    };
  # Create a text file that references every env.
  # Install this, and you will have built versions of
  # the envs available.:
  #
  # `nix-env -iA nixpkgs.envs`
  #
  # Activate env:
  #
  # `nix run nixpkgs.envs.env1`
  in super.writeTextFile {
    name = "envs";
    text = super.lib.attrValues items;
    destination = "/nix/envs";
  } // items;
}

```
Of course, using a different Nixpkgs is always possible with say `fetchTarball`.
