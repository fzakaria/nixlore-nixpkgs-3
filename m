From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _module.args.name gets merged on assignment
Date: Thu, 02 Jun 2022 21:07:50 +0000
Message-ID: <53458.c1145342555@nixpkgs.nixlore.dev>
In-Reply-To: <53458@nixpkgs.nixlore.dev>
References: <53458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53458#issuecomment-1145342555
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dminuoso I don't think we have a viable solution within the module system.

For now I can only recommend to avoid merging in `_module.args.<name>`. You can merge in another option beforehand if you must. E.g. `{ config, lib, ... }: { options.myOption = mkOption xyz; config._module.args.myOption = config.myOption; }`.
