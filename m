From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.3.9 -> 1.4
Date: Thu, 19 Apr 2018 01:32:05 +0000
Message-ID: <39095.rc182613891@nixpkgs.nixlore.dev>
In-Reply-To: <39095.patch.a6ddd639500f@nixpkgs.nixlore.dev>
References: <39095@nixpkgs.nixlore.dev> <39095.patch.a6ddd639500f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39095#discussion_r182613891
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/visualvm/default.nix b/pkgs/development/tools/java/visualvm/default.nix
> @@ -1,27 +1,27 @@
> [...]
> -    url = "https://github.com/visualvm/visualvm.src/releases/download/1.3.9/visualvm_139.zip";
> -    sha256 = "1gkdkxssh51jczhgv680i42jjrlia1vbpcqhxvf45xcq9xj95bm5";
> +    url = "https://github.com/visualvm/visualvm.src/releases/download/${version}/visualvm_${builtins.replaceStrings ["."] [""]  version}.zip";
> +    sha256 = "0qpkal3yc8c8di4dmdglq54a4m7hciqximn5n6hwx2zqnfwx909z";
> +  };
> +
> +  desktopItem = makeDesktopItem {
> +      name = "visualvm";

Any ideas on how to add the icon? There is an icon located at etc/visualvm.icns. Is it ok to just set icon to that location?
