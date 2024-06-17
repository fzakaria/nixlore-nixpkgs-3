From: "honza" <honza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extension that uses native messaging does not work
Date: Mon, 17 Jun 2024 17:39:10 +0000
Message-ID: <47340.c2173972443@nixpkgs.nixlore.dev>
In-Reply-To: <47340@nixpkgs.nixlore.dev>
References: <47340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47340#issuecomment-2173972443
X-GitHub-Login: honza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI the workaround described [here](https://github.com/NixOS/nixpkgs/issues/47340#issuecomment-440645870) was not necessary in anymore in 23.05 but after updating to 23.11 browserpass seems to be broken again. The debug console of the extension shows:
> 
> ```
> Error: No such native application com.github.browserpass.native
> ```
> 
> So I've re-enabled the workaround but the native extension name has changed. The new version is:
> 
> ```nix
> home.file.".mozilla/native-messaging-hosts/com.github.browserpass.native.json".source = "${pkgs.browserpass}/lib/mozilla/native-messaging-hosts/com.github.browserpass.native.json";
> ```

This works for me.
