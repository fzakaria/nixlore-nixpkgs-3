From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: init
Date: Tue, 05 Mar 2019 11:49:04 +0000
Message-ID: <52096.c469651439@nixpkgs.nixlore.dev>
In-Reply-To: <52096@nixpkgs.nixlore.dev>
References: <52096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52096#issuecomment-469651439
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@furrycatherder The problem with that is that you need to know the syntax of the file, and you can't set options in multiple NixOS modules and expect them to merge properly. Strings can only be concatenated together, whereas a Nix value can be merged nicely, which is invaluable for modularity.

@aanderse But then you have the problems of: You can't detect when the user tries to override logFilePath in extraConfig, it will just be ignored or so. Such a `config` option I described is very much like a semantic `extraConfig` type, except that the `extra` part falls away, because we don't need such a hardcoded config file anymore.

Note that doing it this way doesn't in any way limit what default values you may set, you can just do `{ config.services.davmail.config.ports.smtp = mkDefault 1025; }`, etc. So these options aren't really necessary.

In my opinion, NixOS options should ideally only be used for things that *interact* with other parts of NixOS. E.g. take a look at [my murmur module](https://github.com/Infinisil/system/blob/master/config/new-modules/murmur.nix#L22). There's options `enable`, `config`, `openFirewall` and `acmeDomain`, and each of those interact with other modules.
