From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Sun, 13 Oct 2019 10:05:21 +0000
Message-ID: <67507.rc334271347@nixpkgs.nixlore.dev>
In-Reply-To: <67507.patch.823d6698bb18@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev> <67507.patch.823d6698bb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#discussion_r334271347
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
> @@ -0,0 +1,427 @@
> [...]
> +                  <literal>"udppm"</literal>: UDP portmapper.
> +                </para></listitem>
> +              </itemizedlist>
> +            '';
> +          };
> +          bindAddress = mkOption {
> +            type = types.str;
> +            default = "[::]";

It will. I added ```networking.enableIPv6 = false;``` to tests.
