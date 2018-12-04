From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Tue, 04 Dec 2018 18:10:48 +0000
Message-ID: <50328.rc238777136@nixpkgs.nixlore.dev>
In-Reply-To: <50328.patch.8023d67d210d@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev> <50328.patch.8023d67d210d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#discussion_r238777136
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flexmock/default.nix b/pkgs/development/python-modules/flexmock/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "fe95c8727f4db73dc8f2f7b4548bffe7992440a965fefd60da291abda5352c2b";
> +  };
> +
> +  checkInputs = [ nose pytest ];
> +
> +  meta = with lib; {
> +    homepage = https://flexmock.readthedocs.io/en/latest/;
> +    description = "flexmock is a testing library for Python.";

`description` should not have the name of said software in it or a period at the end.
> https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does. 

```suggestion
    description = "A testing library for Python that makes it easy to create mocks, stubs, and fakes";
```
