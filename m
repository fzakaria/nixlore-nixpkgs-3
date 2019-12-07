From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azcopy: 10.0.1 -> 10.3.2
Date: Sat, 07 Dec 2019 23:32:04 +0000
Message-ID: <73613.rc355149807@nixpkgs.nixlore.dev>
In-Reply-To: <73613.patch.0709d4eb320a@nixpkgs.nixlore.dev>
References: <73613@nixpkgs.nixlore.dev> <73613.patch.0709d4eb320a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73613#discussion_r355149807
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azcopy/default.nix b/pkgs/development/tools/azcopy/default.nix
> @@ -1,20 +1,29 @@
> [...]
>      repo = "azure-storage-azcopy";
>      rev = revision;
> -    sha256 = "0v1qli01nnx81186q1d2556w457qkbwypq6yy89ns52pqg941arp";
> +    sha256 = "0n4yns81kwwx725smsgqg8hc693ygqlzrgkqdrhrfszkpm205479";
>    };
>  
> +  modSha256 = "0xf94sq68c75djpc4v9rbzh8mzzhizx9b715i3a5c5p6qr7wyf24";
> +

you can add the following to avoid building `testSuite`
```suggestion
  subPackages = [ "." ];
```
