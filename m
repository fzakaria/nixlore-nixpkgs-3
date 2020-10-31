From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal_tarot: init at 0.1.1
Date: Sat, 31 Oct 2020 14:10:47 +0000
Message-ID: <87688.rc515501012@nixpkgs.nixlore.dev>
In-Reply-To: <87688.patch.7113ce1131e7@nixpkgs.nixlore.dev>
References: <87688@nixpkgs.nixlore.dev> <87688.patch.7113ce1131e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87688#discussion_r515501012
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/terminal_tarot/default.nix b/pkgs/tools/misc/terminal_tarot/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  cargoSha256 = "1djdm8b4q4s17kvn6392qy1zgm4jz14jzijsc4z6xrrn4mhpayvc";
> +
> +  meta = with stdenv.lib; {
> +    description = "Toy application for making tarot readings at the terminal, Written in Rust";
> +    homepage = "https://github.com/aswan89/terminal_tarot";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```

The gpl license variants without the `Plus` or `Only` suffix are deprecated, because they do not specify the license well enough. Use `Plus` if the project has "or later" sections in the actual source code files (not the license). Otherwise, use the `Only` suffix.
 
See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
