From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add jenkins continuous integration server and user.
Date: Wed, 05 Mar 2014 07:29:55 +0000
Message-ID: <1831.c36716784@nixpkgs.nixlore.dev>
In-Reply-To: <1831@nixpkgs.nixlore.dev>
References: <1831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1831#issuecomment-36716784
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coreyoconnor so far the practice in NixOS modules is to have an option to specify the username used. If if it's jenkins, the module would create a user and a group with sane defaults. You can add jenkins user to a group in your configuration without modifying jenkins service (due to Nix design).

See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix as an example.
