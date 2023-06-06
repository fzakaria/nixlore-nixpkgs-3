From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: howdy Windows Hello face recognition on linux
Date: Tue, 06 Jun 2023 08:58:18 +0000
Message-ID: <76928.c1578237227@nixpkgs.nixlore.dev>
In-Reply-To: <76928@nixpkgs.nixlore.dev>
References: <76928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76928#issuecomment-1578237227
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@saikatdas0790 all you have to do is add a nixpkgs input in your flake (assuming you use flakes) or a channel with the latest commit in this PR, and use this in your `configuration.nix`:
```nix
{ inputs, ... }: {
  disabledModules = ["security/pam.nix"];
  imports = [
    "${inputs.nixpkgs-howdy}/nixos/modules/security/pam.nix"
    "${inputs.nixpkgs-howdy}/nixos/modules/services/security/howdy.nix"
    "${inputs.nixpkgs-howdy}/nixos/modules/services/misc/linux-enable-ir-emitter.nix"
  ];
    
  services = {
    howdy = {
      enable = true;
      package = inputs.nixpkgs-howdy.legacyPackages.${pkgs.system}.howdy;
      settings = {
        video.device_path = "/dev/video2";
        # you may not need these
        core.no_confirmation = true;
        video.dark_threshold = 90;
      };
    };

    # in case your IR blaster does not blink, run `sudo linux-enable-ir-emitter configure`
    linux-enable-ir-emitter = {
      enable = true;
      package = inputs.nixpkgs-howdy.legacyPackages.${pkgs.system}.linux-enable-ir-emitter;
    };
  };
}
```

~~However, as per the latest comments in the PR, Howdy's PAM module is poorly written and it will likely crash your screen locker/display manager sooner or later (usually when it cannot detect your face).~~ (works fine now)
We cannot merge it knowing this, so it will likely need a stable rewrite before we can consider merging it.
