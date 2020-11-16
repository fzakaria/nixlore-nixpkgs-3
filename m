From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sourcehut: include module
Date: Mon, 16 Nov 2020 04:25:30 +0000
Message-ID: <65109.c727726902@nixpkgs.nixlore.dev>
In-Reply-To: <65109@nixpkgs.nixlore.dev>
References: <65109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65109#issuecomment-727726902
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox I am by no means an expert, so take my advice with a grain of salt.
The first step is to test the current PR.
  for that, you need to copy the files of this PR on a nixos machine, add an `imports = [ ./sourcehut.nix]` in the imports of your `configuration.nix` file. `sourcehut.nix` should just include the content of the `sourcehut/default.nix` from this PR. Then you can add inside your `configuration.nix` the proper configuration for the sourcehut service. I've found the configuration that @eadwu uses https://github.com/eadwu/nixos-configuration/tree/master/nixops/sourcehut for reference

Let me know if anything doesn't make sense.
